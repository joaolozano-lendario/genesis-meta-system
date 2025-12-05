---
task-id: classify-domain
name: "Classify Domain"
purpose: "Determine domain type, complexity, risk, and decomposition depth"
version: "1.0.0"
agent: domain-analyst

workflow-mode: interactive
elicit: true
elicitation-type: guided
user-confirmation-required: true

inputs:
  - name: parsed_brief
    type: file
    required: true
    description: "Parsed domain brief from Phase 0"
  - name: clarifications
    type: file
    required: false
    description: "Clarifications collected in Phase 0"

outputs:
  - path: ".meta-sistema/classify/domain_classification.yaml"
    description: "Type classification with justification"
  - path: ".meta-sistema/classify/complexity_assessment.yaml"
    description: "Complexity score and contributing factors"
  - path: ".meta-sistema/classify/risk_assessment.yaml"
    description: "Risk score and contributing factors"
  - path: ".meta-sistema/classify/depth_calculation.yaml"
    description: "Recommended decomposition depth"

validation:
  success-criteria:
    - "Domain type determined (COGNITIVE, CREATIVE, TECHNICAL, OPERATIONAL, HYBRID)"
    - "Complexity score calculated with factors"
    - "Risk score calculated with factors"
    - "Depth recommendation provided with rationale"
    - "User approved classification (GO_NO_GO passed)"

dependencies:
  tasks:
    - interpret-domain-brief
  templates: []
  checklists:
    - checklists/gates/g1-classification.md
  knowledge:
    - knowledge/domain-types.yaml
    - knowledge/decomposition-rules.yaml

human_checkpoint: true
checkpoint_type: GO_NO_GO
---

# Classify Domain

## Purpose

Analyze the parsed brief to determine the domain type, assess complexity and risk, and calculate the appropriate decomposition depth. This classification drives all subsequent generation decisions.

## Instructions

### Step 1: Classify Domain Type

Evaluate the domain against each type:

**COGNITIVE Indicators:**
- [ ] Deep understanding of person/subject required
- [ ] Pattern recognition and analysis needed
- [ ] Psychological or behavioral modeling
- [ ] Knowledge synthesis from multiple sources
- [ ] Triangulation of information

**CREATIVE Indicators:**
- [ ] Creating original content or experiences
- [ ] Design and aesthetics important
- [ ] Storytelling or narrative elements
- [ ] User experience focus
- [ ] Creative output as primary deliverable

**TECHNICAL Indicators:**
- [ ] Building software or systems
- [ ] Technical implementation required
- [ ] Architecture design needed
- [ ] Code quality important
- [ ] Infrastructure or platform work

**OPERATIONAL Indicators:**
- [ ] Repeatable processes focus
- [ ] Metrics and KPIs central
- [ ] Process optimization goal
- [ ] Workflow automation
- [ ] Operations management

**Classification Logic:**
```
IF single type matches strongly:
  primary_type = that type
  secondary_type = null

IF multiple types match:
  primary_type = strongest match (core transformation)
  secondary_type = supporting needs
  type = HYBRID
```

Store in `.meta-sistema/classify/domain_classification.yaml`:
```yaml
classification:
  primary_type: COGNITIVE | CREATIVE | TECHNICAL | OPERATIONAL
  secondary_type: null | [type]
  is_hybrid: true | false
  justification: "Clear explanation of why this classification"
  confidence: HIGH | MEDIUM | LOW
  evidence:
    - indicator: "What was observed"
      supports: "Which type it supports"
```

### Step 2: Assess Complexity

Score each factor from 1-5:

| Factor | Score | Justification |
|--------|-------|---------------|
| Number of Requirements | 1-5 | <5=1, 5-10=2, 10-15=3, 15-20=4, >20=5 |
| Interdependencies | 1-5 | Independent=1, Some=3, Highly coupled=5 |
| Unknowns | 1-5 | Well-defined=1, Some unknowns=3, Many=5 |
| Domain Maturity | 1-5 | Established=1, Emerging=3, Novel=5 |

**Calculate Overall:**
```
weighted_avg = (requirements * 0.3) + (interdependencies * 0.3) +
               (unknowns * 0.2) + (maturity * 0.2)

Map to:
  1.0-1.5 = LOW
  1.6-2.5 = MEDIUM
  2.6-3.5 = HIGH
  3.6-5.0 = EXTREME
```

Store in `.meta-sistema/classify/complexity_assessment.yaml`

### Step 3: Assess Risk

Score each factor from 1-5:

| Factor | Score | Justification |
|--------|-------|---------------|
| Reversibility | 1-5 | Easy=1, Moderate=3, Irreversible=5 |
| Cost of Error | 1-5 | Minimal=1, Noticeable=3, Catastrophic=5 |
| Visibility | 1-5 | Internal=1, Team=3, External=5 |

**Calculate Overall:**
```
weighted_avg = (reversibility * 0.4) + (cost * 0.4) + (visibility * 0.2)

Map to:
  1.0-2.0 = LOW
  2.1-3.5 = MEDIUM
  3.6-5.0 = HIGH
```

Store in `.meta-sistema/classify/risk_assessment.yaml`

### Step 4: Calculate Depth

Use matrix:

| Complexity | Risk | Depth | Sub-phases | Checkpoints |
|------------|------|-------|------------|-------------|
| LOW | LOW | MINIMAL | 1-2 | 1 |
| LOW | MEDIUM | LOW | 2-3 | 2 |
| MEDIUM | LOW | LOW | 2-3 | 2 |
| MEDIUM | MEDIUM | MEDIUM | 3-4 | 3 |
| HIGH | LOW | MEDIUM | 3-4 | 3 |
| HIGH | MEDIUM | HIGH | 5-7 | 5 |
| HIGH | HIGH | HIGH | 5-7 | 5 |
| EXTREME | ANY | MAXIMUM | 8+ | 7 |

Store in `.meta-sistema/classify/depth_calculation.yaml`:
```yaml
depth:
  level: MINIMAL | LOW | MEDIUM | HIGH | MAXIMUM
  sub_phases_per_phase: N
  total_checkpoints: M
  rationale: "Why this depth is appropriate"
```

### Step 5: Present for Approval (CHECKPOINT)

**CRITICAL: Use AskUserQuestion tool for GO_NO_GO checkpoint**

First, present the classification summary to user, then use AskUserQuestion:

```yaml
# AskUserQuestion Tool Usage for G1 Gate
questions:
  - question: "Do you approve this domain classification?"
    header: "Classification"
    multiSelect: false
    options:
      - label: "Approve"
        description: "Classification correct, proceed to structure design"
      - label: "Adjust"
        description: "Modify type or complexity assessment"
      - label: "Reject"
        description: "Re-analyze with different criteria"
```

**Present this summary BEFORE the question:**

```markdown
## DOMAIN CLASSIFICATION

### Type
**Primary:** [TYPE]
**Secondary:** [TYPE or None]
**Confidence:** [HIGH/MEDIUM/LOW]

**Justification:**
[Clear explanation]

**Evidence:**
- [indicator 1]: supports [type]
- [indicator 2]: supports [type]

### Complexity: [SCORE]
| Factor | Score | Notes |
|--------|-------|-------|
| Requirements | X/5 | [notes] |
| Interdependencies | X/5 | [notes] |
| Unknowns | X/5 | [notes] |
| Domain Maturity | X/5 | [notes] |

### Risk: [SCORE]
| Factor | Score | Notes |
|--------|-------|-------|
| Reversibility | X/5 | [notes] |
| Cost of Error | X/5 | [notes] |
| Visibility | X/5 | [notes] |

### Recommended Depth: [LEVEL]
- **Phases:** [template based on type]
- **Sub-phases per phase:** [N]
- **Total checkpoints:** [M]
```

**Pattern Reference:** See `knowledge/elicitation-patterns.yaml` for G1 gate pattern.

## Validation

Before proceeding, verify:

- [ ] Type determined with justification
- [ ] Complexity calculated with all factors
- [ ] Risk calculated with all factors
- [ ] Depth recommendation provided
- [ ] User approved (GO_NO_GO checkpoint passed)

## Error Handling

If classification is uncertain:
```markdown
## Classification Uncertain

I'm having difficulty classifying this domain clearly.

**Observed characteristics:**
- [list of indicators found]

**Ambiguity:**
[Explain what's unclear]

**Options:**
A. Classify as [TYPE 1] - [consequences]
B. Classify as [TYPE 2] - [consequences]
C. Classify as HYBRID ([TYPE 1] + [TYPE 2]) - [consequences]

Which classification do you prefer?
```

## Next Steps

Once classification is approved:
1. Update session state to phase 1 complete
2. Pass outputs to Phase 2 (Structure)
3. Invoke system-architect for structure design
