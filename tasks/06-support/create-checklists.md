---
task-id: create-checklists
name: "Create System Checklists"
purpose: "Generate validation checklists for gates and quality assurance"
version: "1.0.0"
agent: component-generator

workflow-mode: batch
elicit: false
elicitation-type: minimal
user-confirmation-required: false

prerequisites:
  - "Phase 5 Task Definition complete"
  - "gates.yaml exists"
  - "tasks_spec.yaml exists"

inputs:
  - name: gates
    type: file
    required: true
    description: "Gate definitions from Phase 2"
  - name: tasks_spec
    type: file
    required: true
    description: "Task specifications from Phase 5"
  - name: domain_classification
    type: file
    required: true
    description: "Domain type for checklist customization"
  - name: architecture
    type: file
    required: true
    description: "System architecture"

outputs:
  - path: ".meta-sistema/support/checklists/"
    description: "Directory with generated checklists"
    format: md
  - path: ".meta-sistema/support/checklists-index.yaml"
    description: "Index of all checklists"
    format: yaml

validation:
  success-criteria:
    - "Checklists for all gates"
    - "Task completion checklists"
    - "Quality assurance checklists"
    - "Checklists index generated"

dependencies:
  tasks:
    - define-tasks
    - design-structure
  templates: []
  checklists:
    - checklists/completeness-checklist.md
  knowledge:
    - knowledge/principles-reference.md

human_checkpoint: false
checkpoint_type: null
---

# Create System Checklists

## Purpose

Generate checklists that will be used at gates and for quality assurance in the target system. Checklists encode validation criteria and ensure nothing is missed during execution.

## When to Use

**Use this task when:**
- Gates are defined
- Task specifications complete
- Ready to generate support files

**Do NOT use when:**
- Structure not yet designed
- Checklist modification needed (use modify-checklist)
- Running validation (that's Phase 8)

---

## The Process

```
┌─────────────────────────────────────────────────────────────────┐
│                    CREATE CHECKLISTS FLOW                       │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  [Gates]─────────►[Gate Checklists]                            │
│                                                                 │
│  [Tasks]─────────►[Task Completion Checklists]                 │
│                                                                 │
│  [Principles]────►[Quality Checklists]                         │
│                                                                 │
│  [Domain Type]───►[Domain-Specific Checklists]                 │
│                                                                 │
│                          │                                      │
│                          ▼                                      │
│              [checklists/ + checklists-index.yaml]             │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## Step 1: Generate Gate Checklists

For each gate, create validation checklist:

```markdown
# Gate Checklist Template

## G{N} - {Gate Name}

**Gate Type:** {GO_NO_GO | REVIEW | APPROVAL}
**After Phase:** P{N}
**Purpose:** {Gate purpose}

### Entry Criteria
Before presenting this gate, verify:

- [ ] All Phase P{N} outputs generated
- [ ] No critical errors in Phase P{N}
- [ ] Required inputs for gate available

### Validation Items

#### {Category 1}
- [ ] {Check item 1}
- [ ] {Check item 2}
- [ ] {Check item 3}

#### {Category 2}
- [ ] {Check item 4}
- [ ] {Check item 5}

### Quality Checks
- [ ] Outputs are complete (no placeholders)
- [ ] Outputs follow template format
- [ ] References are valid

### Decision Criteria

| Decision | Criteria |
|----------|----------|
| PASS | All items checked, no critical issues |
| CONDITIONAL | Minor issues, can proceed with notes |
| FAIL | Critical issues, must resolve |

### On PASS
- Proceed to Phase P{N+1}
- Log gate passage

### On FAIL
- Document issues
- Return to Phase P{N}
- Re-execute failed items
```

### Gate Checklist Examples

```markdown
# G0 - Understanding Gate

**Gate Type:** REVIEW
**After Phase:** P0 (Interpret)
**Purpose:** Validate understanding of domain brief

### Validation Items

#### Brief Completeness
- [ ] Name extracted and valid
- [ ] Description is clear
- [ ] Core transformation identified
- [ ] Domain type specified or inferable

#### Gap Resolution
- [ ] All critical gaps identified
- [ ] Clarifications gathered for gaps
- [ ] No unresolved ambiguities

#### User Validation
- [ ] Summary presented to user
- [ ] User confirmed understanding
- [ ] Corrections incorporated
```

```markdown
# G1 - Classification Gate

**Gate Type:** GO_NO_GO
**After Phase:** P1 (Classify)
**Purpose:** Approve domain classification

### Validation Items

#### Classification
- [ ] Domain type determined
- [ ] Type justification provided
- [ ] Confidence level stated
- [ ] Evidence documented

#### Complexity Assessment
- [ ] All factors scored
- [ ] Weighted average calculated
- [ ] Level determined (LOW/MEDIUM/HIGH/EXTREME)

#### Risk Assessment
- [ ] All risk factors scored
- [ ] Risk level calculated
- [ ] Mitigation considerations noted

#### Depth Recommendation
- [ ] Depth level recommended
- [ ] Sub-phase count determined
- [ ] Checkpoint count determined
```

---

## Step 2: Generate Task Completion Checklists

For critical tasks, create completion checklists:

```markdown
# Task Completion Checklist: {task-id}

**Task:** {Task Name}
**Phase:** P{N}
**Agent:** {agent-id}

### Pre-Execution
- [ ] All inputs available
- [ ] Dependencies complete
- [ ] Agent context loaded

### Execution
- [ ] Step 1 completed: {step 1}
- [ ] Step 2 completed: {step 2}
- [ ] Step 3 completed: {step 3}

### Outputs
- [ ] Output 1 generated: {output 1}
- [ ] Output 2 generated: {output 2}

### Quality
- [ ] Outputs are valid (parseable)
- [ ] No placeholder values
- [ ] References are correct

### Post-Execution
- [ ] Outputs saved to correct location
- [ ] Session state updated
- [ ] Ready for next task
```

---

## Step 3: Generate Quality Assurance Checklists

Create checklists based on principles:

```markdown
# Quality Assurance Checklist

## System Quality Standards

Based on GENESIS Principles (P1-P20)

### P1: Parallelism-First
- [ ] Independent tasks identified
- [ ] Parallel blocks documented
- [ ] No unnecessary sequencing

### P2: State-Externalized
- [ ] All state in files (not memory)
- [ ] Session state in YAML
- [ ] State is recoverable

### P4: Checkpoints-Strategic
- [ ] Gates at critical decisions
- [ ] Human confirmation at GO_NO_GO
- [ ] No skipped checkpoints

### P7: Completeness
- [ ] All outputs have all fields
- [ ] No placeholder values
- [ ] No TODO comments

### P8: Unique IDs
- [ ] No duplicate IDs
- [ ] IDs follow naming convention
- [ ] IDs are consistent

### P12: Clarify-Before-Execute
- [ ] Ambiguities resolved before action
- [ ] User confirms understanding
- [ ] No assumptions made

### P18: Elicitation-Non-Negotiable
- [ ] Critical decisions have checkpoints
- [ ] User input gathered when needed
- [ ] No silent defaults on critical items
```

---

## Step 4: Generate Domain-Specific Checklists

Add checklists specific to domain type:

### COGNITIVE Domain Checklists
```markdown
# Cognitive Quality Checklist

## Source Material Quality
- [ ] Sources are authoritative
- [ ] Multiple sources consulted
- [ ] Contradictions noted

## Analysis Quality
- [ ] Patterns have evidence
- [ ] Insights are grounded
- [ ] Confidence levels stated

## Fidelity Quality
- [ ] Generated matches source
- [ ] No fabricated content
- [ ] Attributions correct
```

### CREATIVE Domain Checklists
```markdown
# Creative Quality Checklist

## Concept Quality
- [ ] Concept is original
- [ ] Rationale is clear
- [ ] Aligns with brief

## Design Quality
- [ ] Specifications complete
- [ ] Constraints respected
- [ ] Deliverables defined

## Production Quality
- [ ] Artifacts complete
- [ ] Quality standards met
- [ ] Ready for delivery
```

### TECHNICAL Domain Checklists
```markdown
# Technical Quality Checklist

## Architecture Quality
- [ ] Components defined
- [ ] Interfaces documented
- [ ] Dependencies mapped

## Implementation Quality
- [ ] Code follows standards
- [ ] Error handling present
- [ ] Tests included

## Integration Quality
- [ ] Components integrate
- [ ] Tests pass
- [ ] Documentation complete
```

### OPERATIONAL Domain Checklists
```markdown
# Operational Quality Checklist

## Process Quality
- [ ] Process is complete
- [ ] Steps are clear
- [ ] Actors defined

## Optimization Quality
- [ ] Improvements identified
- [ ] Impact quantified
- [ ] Effort estimated

## Monitoring Quality
- [ ] Metrics defined
- [ ] Thresholds set
- [ ] Alerts configured
```

---

## Step 5: Generate Checklist Index

Create index of all checklists:

```yaml
# .meta-sistema/support/checklists-index.yaml
checklists_index:
  total_checklists: N
  by_category:
    gate: X
    task: Y
    quality: Z
    domain: W

  checklists:
    # Gate checklists
    - id: g0-understanding
      file: checklists/gates/g0-understanding.md
      category: gate
      gate: G0
      phase: P0

    - id: g1-classification
      file: checklists/gates/g1-classification.md
      category: gate
      gate: G1
      phase: P1

    # Task checklists
    - id: task-parse-brief
      file: checklists/tasks/parse-domain-brief.md
      category: task
      task: parse-domain-brief

    # Quality checklists
    - id: qa-principles
      file: checklists/quality/principles-qa.md
      category: quality
      scope: system

    # Domain checklists
    - id: domain-{type}-quality
      file: checklists/domain/{type}-quality.md
      category: domain
      domain_type: {type}

  by_gate:
    G0: g0-understanding
    G1: g1-classification
    # Continue for all gates...

  by_phase:
    P0: [g0-understanding, task-parse-brief, task-identify-gaps]
    P1: [g1-classification, task-classify-domain]
    # Continue for all phases...
```

---

## Success Criteria Checklist

- [ ] Gate checklists for all gates
- [ ] Task checklists for critical tasks
- [ ] Quality assurance checklist generated
- [ ] Domain-specific checklists created
- [ ] Checklists index generated
- [ ] All checklists are valid markdown

---

## Error Handling

### Missing Gate Definition
**Symptom:** Cannot find gate to create checklist for
**Cause:** Gate not in gates.yaml
**Resolution:** Create gate first or skip checklist

### Incomplete Criteria
**Symptom:** Checklist has empty sections
**Cause:** Insufficient information
**Resolution:** Add placeholder, flag for review

### Duplicate Checklist
**Symptom:** Same checklist ID exists
**Cause:** ID collision
**Resolution:** Make IDs unique

---

## Notes

- **Parallel Execution:** Can run in parallel with create-templates and create-knowledge
- **Checklist Granularity:** Balance detail with usability
- **Domain Customization:** Essential for relevant validation

---

## Related Tasks

- `design-structure` - Prerequisite: provides gates
- `define-tasks` - Prerequisite: provides task specs
- `create-templates` - Parallel: other support file creation
- `create-knowledge` - Parallel: other support file creation
- `validate-system` - Uses checklists for validation
