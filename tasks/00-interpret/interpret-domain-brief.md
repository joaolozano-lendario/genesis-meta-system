---
task-id: interpret-domain-brief
name: "Interpret Domain Brief"
purpose: "Parse, validate, and understand the domain brief completely"
version: "1.0.0"
agent: domain-analyst

workflow-mode: interactive
elicit: true
elicitation-type: guided
user-confirmation-required: true

inputs:
  - name: domain_brief
    type: file
    required: true
    description: "YAML file with domain brief (or inline content)"

outputs:
  - path: ".meta-sistema/interpret/parsed_brief.yaml"
    description: "Structured parsed brief with all fields extracted"
  - path: ".meta-sistema/interpret/gaps_identified.yaml"
    description: "List of gaps and ambiguities found in the brief"
  - path: ".meta-sistema/interpret/clarifications.yaml"
    description: "User responses to clarification questions"

validation:
  success-criteria:
    - "Domain brief has name, slug, description"
    - "Domain type is specified or can be inferred"
    - "Core transformation is clearly stated"
    - "All critical gaps have been resolved via elicitation"

dependencies:
  tasks: []
  templates: []
  checklists:
    - checklists/gates/g0-understanding.md

human_checkpoint: true
checkpoint_type: REVIEW
---

# Interpret Domain Brief

## Purpose

Parse the domain brief provided by the user, identify any gaps or ambiguities, and clarify with user before proceeding to classification. This is the foundation for the entire generation process.

## Instructions

### Step 1: Receive and Parse Domain Brief

1. Check if domain brief was provided:
   - As inline YAML in the command
   - As a file path
   - Neither (need to request)

2. If provided, extract these fields:
   ```yaml
   domain_brief:
     name: string          # Required
     slug: string          # Required (or generate from name)
     description: string   # Required
     domain_type: string   # Optional (will classify if not provided)
     core_transformation: string  # Required

   requirements:
     functional: []        # Optional
     non_functional: []    # Optional
     constraints: []       # Optional
     assumptions: []       # Optional

   context:
     target_audience: {}   # Optional
     existing_systems: []  # Optional
     reference_systems: [] # Optional
     domain_knowledge: []  # Optional

   preferences:
     autonomy_level: string    # Optional
     checkpoint_frequency: string  # Optional
   ```

3. Store parsed result in `.meta-sistema/interpret/parsed_brief.yaml`

### Step 2: Identify Gaps

For each required field, check if:
- Present and not empty
- Clear and unambiguous
- Sufficient for classification

Document gaps:
```yaml
gaps:
  - field: "name"
    status: "present" | "missing" | "ambiguous"
    notes: "any clarification needed"

  - field: "description"
    status: "present" | "missing" | "ambiguous"
    notes: "any clarification needed"
```

Store in `.meta-sistema/interpret/gaps_identified.yaml`

### Step 3: Elicit Clarifications (if gaps exist)

**CRITICAL: Use AskUserQuestion tool for all elicitation**

For each gap, use the AskUserQuestion tool:

```yaml
# AskUserQuestion Tool Usage
questions:
  - question: "What should this system be called?"
    header: "Name"
    multiSelect: false
    options:
      - label: "Suggest name"
        description: "I'll suggest a name based on the description"
      - label: "Provide name"
        description: "I'll provide the exact name to use"

  - question: "What is the primary purpose of this system?"
    header: "Purpose"
    multiSelect: false
    options:
      - label: "Generate"
        description: "Create new artifacts or content"
      - label: "Analyze"
        description: "Analyze existing data or content"
      - label: "Transform"
        description: "Convert from one form to another"
      - label: "Automate"
        description: "Automate repetitive processes"
```

**Pattern Reference:** See `knowledge/elicitation-patterns.yaml` for standard patterns.

Wait for user response. Store clarifications in `.meta-sistema/interpret/clarifications.yaml`.

### Step 4: Validate Understanding

Present summary to user for confirmation:

```markdown
## Understanding Summary

Based on your input, here's what I understand:

**System Name:** [name]
**Purpose:** [description summary]
**Core Transformation:** From [X] to [Y]

**Domain Characteristics:**
- [characteristic 1]
- [characteristic 2]

**Key Requirements:**
- [requirement 1]
- [requirement 2]

---

Is this understanding correct?
- YES: Proceed to classification
- NO: Please correct my understanding
- ADJUST: I need to modify [specific aspect]
```

## Validation

Before proceeding, verify:

- [ ] All required fields present (name, slug, description, core_transformation)
- [ ] No critical gaps remaining
- [ ] User has confirmed understanding

## Error Handling

If domain brief is not provided:
```markdown
## Domain Brief Required

To generate a Claude Code Native system, I need a domain brief.
Please provide:

1. **Name**: What should this system be called?
2. **Description**: What does this system do? (2-3 sentences)
3. **Core Transformation**: What does it transform? (From X to Y)

Optional but helpful:
- Domain type (COGNITIVE, CREATIVE, TECHNICAL, OPERATIONAL)
- Key requirements
- Target audience
```

## Next Steps

Once understanding is validated:
1. Update session state to phase 0 complete
2. Pass outputs to Phase 1 (Classification)
3. Invoke domain-analyst for classification
