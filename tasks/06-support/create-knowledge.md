---
task-id: create-knowledge
name: "Create System Knowledge Base"
purpose: "Compile domain-specific knowledge for the target system"
version: "1.0.0"
agent: component-generator

workflow-mode: batch
elicit: false
elicitation-type: minimal
user-confirmation-required: false

prerequisites:
  - "Phase 5 Task Definition complete"
  - "domain_classification.yaml exists"
  - "All previous phase outputs exist"

inputs:
  - name: domain_classification
    type: file
    required: true
    description: "Domain type for knowledge customization"
  - name: parsed_brief
    type: file
    required: true
    description: "Original domain brief"
  - name: agents
    type: file
    required: true
    description: "Agent specifications"
  - name: tasks_spec
    type: file
    required: true
    description: "Task specifications"

outputs:
  - path: ".meta-sistema/support/knowledge/"
    description: "Directory with domain knowledge files"
    format: yaml
  - path: ".meta-sistema/support/knowledge-index.yaml"
    description: "Index of all knowledge files"
    format: yaml

validation:
  success-criteria:
    - "Core knowledge files generated"
    - "Domain-specific knowledge included"
    - "References validated"
    - "Knowledge index generated"

dependencies:
  tasks:
    - define-tasks
    - define-agents
  templates: []
  checklists: []
  knowledge:
    - knowledge/principles-reference.md
    - knowledge/domain-types.yaml

human_checkpoint: false
checkpoint_type: null
---

# Create System Knowledge Base

## Purpose

Compile the knowledge base for the target system. Knowledge files provide context, patterns, and reference information that agents need to execute their tasks effectively.

## When to Use

**Use this task when:**
- Domain is classified
- Agents and tasks defined
- Ready to compile knowledge

**Do NOT use when:**
- Classification not complete
- Knowledge modification needed (use modify-knowledge)
- Already in generation phase

---

## The Process

```
┌─────────────────────────────────────────────────────────────────┐
│                    CREATE KNOWLEDGE FLOW                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  [Domain Brief]──►[Extract Domain Knowledge]                   │
│                                                                 │
│  [Classification]──►[Domain Type Knowledge]                    │
│                                                                 │
│  [GENESIS KB]──►[Filter Applicable Knowledge]                  │
│                                                                 │
│  [Agents]──────►[Agent-Specific Knowledge]                     │
│                                                                 │
│                          │                                      │
│                          ▼                                      │
│              [knowledge/ + knowledge-index.yaml]               │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## Step 1: Identify Knowledge Requirements

Determine what knowledge the target system needs:

```yaml
knowledge_requirements:
  # Universal (all systems need these)
  universal:
    - principles-reference.md    # GENESIS principles
    - workflow-patterns.yaml     # Common workflow patterns
    - error-handling.yaml        # Error handling strategies
    - session-management.yaml    # Session state management

  # Domain-specific
  domain_specific:
    COGNITIVE:
      - analysis-patterns.yaml
      - synthesis-patterns.yaml
      - fidelity-validation.yaml
      - triangulation-methods.yaml

    CREATIVE:
      - creative-patterns.yaml
      - design-principles.yaml
      - critique-framework.yaml
      - iteration-patterns.yaml

    TECHNICAL:
      - architecture-patterns.yaml
      - coding-standards.yaml
      - testing-patterns.yaml
      - deployment-patterns.yaml

    OPERATIONAL:
      - process-patterns.yaml
      - optimization-patterns.yaml
      - metrics-patterns.yaml
      - automation-patterns.yaml

  # Agent-specific
  agent_specific:
    domain-analyst:
      - domain-analysis.yaml
      - classification-rules.yaml

    system-architect:
      - architecture-principles.yaml
      - decomposition-rules.yaml

    component-generator:
      - generation-patterns.yaml
      - template-patterns.yaml

    system-validator:
      - validation-rules.yaml
      - quality-metrics.yaml
```

---

## Step 2: Extract Domain Knowledge from Brief

Parse domain brief for domain-specific knowledge:

```yaml
# Knowledge extracted from domain brief
domain_knowledge:
  # From brief description
  concepts:
    - name: "{Concept 1}"
      definition: "{What it means}"
      related: ["{Concept 2}"]

    - name: "{Concept 2}"
      definition: "{What it means}"
      related: ["{Concept 1}"]

  # From requirements
  rules:
    - name: "{Rule 1}"
      description: "{What it enforces}"
      priority: high | medium | low

  # From constraints
  constraints:
    - name: "{Constraint 1}"
      type: technical | business | user
      impact: "{How it affects system}"

  # From context
  context:
    audience: "{Target audience description}"
    existing_systems: ["{System 1}", "{System 2}"]
    domain_terminology:
      - term: "{Term 1}"
        meaning: "{Definition}"
```

Store in `.meta-sistema/support/knowledge/domain-specific.yaml`

---

## Step 3: Generate Core Knowledge Files

Create essential knowledge files:

### Principles Reference
```yaml
# .meta-sistema/support/knowledge/principles.yaml
principles:
  # Subset of P1-P20 most relevant to this domain
  core:
    - id: P1
      name: "Parallelism-First"
      relevance: "{How it applies to this domain}"
      implementation: "{Specific guidance}"

    - id: P4
      name: "Checkpoints-Strategic"
      relevance: "{How it applies to this domain}"
      implementation: "{Specific guidance}"

  # Domain-specific principles
  domain:
    - id: D1
      name: "{Domain Principle 1}"
      description: "{What it means}"
      examples: ["{Example 1}"]
```

### Workflow Patterns
```yaml
# .meta-sistema/support/knowledge/workflow-patterns.yaml
workflow_patterns:
  # Common patterns for this domain
  patterns:
    - name: "{Pattern 1}"
      description: "{What it does}"
      when_to_use: "{Conditions}"
      template: |
        {Pattern implementation}

    - name: "{Pattern 2}"
      description: "{What it does}"
      when_to_use: "{Conditions}"
```

### Error Handling
```yaml
# .meta-sistema/support/knowledge/error-handling.yaml
error_handling:
  strategies:
    - type: recoverable
      description: "Errors that can be recovered from"
      action: "retry | fallback | prompt_user"

    - type: fatal
      description: "Errors that require restart"
      action: "log | abort | escalate"

  common_errors:
    - error: "{Error type 1}"
      cause: "{Typical cause}"
      resolution: "{How to resolve}"

    - error: "{Error type 2}"
      cause: "{Typical cause}"
      resolution: "{How to resolve}"
```

### Session Management
```yaml
# .meta-sistema/support/knowledge/session.yaml
session_management:
  state_files:
    - file: "session-state.yaml"
      purpose: "Current execution state"
      update_frequency: "after each task"

    - file: "checkpoint-log.yaml"
      purpose: "Gate passage log"
      update_frequency: "at each gate"

  recovery:
    enabled: true
    checkpoint_interval: "after each gate"
    resume_from: "last successful gate"
```

---

## Step 4: Generate Agent-Specific Knowledge

Create knowledge tailored to each agent:

```yaml
# .meta-sistema/support/knowledge/agents/{agent-id}.yaml
agent_knowledge:
  agent: "{agent-id}"

  expertise:
    - area: "{Expertise area 1}"
      depth: deep | moderate | surface
      references: ["{Reference 1}"]

    - area: "{Expertise area 2}"
      depth: deep | moderate | surface

  patterns:
    - name: "{Pattern agent uses}"
      description: "{How agent applies it}"

  guidelines:
    - do: "{What to do}"
    - avoid: "{What to avoid}"

  tools:
    preferred:
      - tool: "{Tool 1}"
        use_for: "{Purpose}"
      - tool: "{Tool 2}"
        use_for: "{Purpose}"

    avoid:
      - tool: "{Tool to avoid}"
        reason: "{Why}"
```

---

## Step 5: Generate Domain-Type Knowledge

Based on classification, generate type-specific knowledge:

### COGNITIVE Domain Knowledge
```yaml
# For COGNITIVE domains
cognitive_knowledge:
  analysis:
    methods:
      - triangulation
      - pattern_recognition
      - source_validation

    principles:
      - "Never fabricate - always source"
      - "Confidence levels required"
      - "Multiple sources preferred"

  synthesis:
    methods:
      - framework_building
      - insight_generation
      - model_creation

  validation:
    methods:
      - fidelity_check
      - source_comparison
      - expert_review
```

### CREATIVE Domain Knowledge
```yaml
# For CREATIVE domains
creative_knowledge:
  ideation:
    methods:
      - brainstorming
      - reference_analysis
      - constraint_exploration

  design:
    principles:
      - "Form follows function"
      - "Constraints breed creativity"
      - "Iterate and refine"

  production:
    quality_standards:
      - "Polish before delivery"
      - "Consistency across outputs"
      - "Meet specifications"
```

### TECHNICAL Domain Knowledge
```yaml
# For TECHNICAL domains
technical_knowledge:
  architecture:
    patterns:
      - component_based
      - layered
      - event_driven

    principles:
      - "Separation of concerns"
      - "DRY - Don't Repeat Yourself"
      - "SOLID principles"

  implementation:
    standards:
      - "Clean code"
      - "Error handling"
      - "Documentation"
```

### OPERATIONAL Domain Knowledge
```yaml
# For OPERATIONAL domains
operational_knowledge:
  processes:
    documentation:
      - process_maps
      - swimlane_diagrams
      - RACI_matrices

  optimization:
    methods:
      - bottleneck_analysis
      - waste_elimination
      - automation_opportunities

  metrics:
    types:
      - efficiency
      - quality
      - timeliness
```

---

## Step 6: Generate Knowledge Index

Create index of all knowledge files:

```yaml
# .meta-sistema/support/knowledge-index.yaml
knowledge_index:
  total_files: N
  by_category:
    universal: X
    domain: Y
    agent: Z

  files:
    # Universal knowledge
    - id: principles
      file: knowledge/principles.yaml
      category: universal
      used_by: [all_agents]

    - id: workflow-patterns
      file: knowledge/workflow-patterns.yaml
      category: universal
      used_by: [system-architect, component-generator]

    - id: error-handling
      file: knowledge/error-handling.yaml
      category: universal
      used_by: [all_agents]

    - id: session
      file: knowledge/session.yaml
      category: universal
      used_by: [all_agents]

    # Domain knowledge
    - id: domain-specific
      file: knowledge/domain-specific.yaml
      category: domain
      used_by: [domain-analyst]

    - id: domain-type
      file: knowledge/{domain_type}.yaml
      category: domain
      used_by: [all_agents]

    # Agent knowledge
    - id: agent-{agent-id}
      file: knowledge/agents/{agent-id}.yaml
      category: agent
      used_by: [{agent-id}]

  by_agent:
    domain-analyst: [principles, domain-specific, agent-domain-analyst]
    system-architect: [principles, workflow-patterns, agent-system-architect]
    # Continue for all agents...

  auto_load:
    on_session_start: [principles, session]
    on_agent_activate: [agent-{agent-id}]
    on_phase_start: [domain-specific]
```

---

## Success Criteria Checklist

- [ ] Core knowledge files generated
- [ ] Domain-specific knowledge extracted
- [ ] Agent-specific knowledge created
- [ ] Domain-type knowledge included
- [ ] Knowledge index generated
- [ ] All files are valid YAML

---

## Error Handling

### Insufficient Domain Info
**Symptom:** Cannot extract domain knowledge
**Cause:** Brief lacks detail
**Resolution:** Use defaults, flag for review

### Knowledge Conflict
**Symptom:** Conflicting information in knowledge files
**Cause:** Inconsistent sources
**Resolution:** Prioritize domain brief over defaults

### Missing Agent Knowledge
**Symptom:** No knowledge for agent
**Cause:** Agent added without knowledge mapping
**Resolution:** Generate default agent knowledge

---

## Notes

- **Parallel Execution:** Can run in parallel with create-templates and create-checklists
- **Knowledge Scope:** Balance comprehensiveness with relevance
- **Auto-Loading:** Configure which knowledge loads when

---

## Related Tasks

- `define-agents` - Prerequisite: provides agent list
- `define-tasks` - Prerequisite: provides task context
- `create-templates` - Parallel: other support file creation
- `create-checklists` - Parallel: other support file creation
- `generate-all` - Uses knowledge in generation
