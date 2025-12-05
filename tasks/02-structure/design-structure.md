---
task-id: design-structure
name: "Design System Structure"
purpose: "Create the architectural blueprint for the target system"
version: "1.0.0"
agent: system-architect

workflow-mode: interactive
elicit: true
elicitation-type: guided
user-confirmation-required: true

prerequisites:
  - "Phase 1 Classification complete (G1 passed)"
  - "domain_classification.yaml exists"
  - "depth_calculation.yaml exists"

inputs:
  - name: domain_classification
    type: file
    required: true
    description: "Domain classification from Phase 1"
  - name: depth_calculation
    type: file
    required: true
    description: "Recommended depth from Phase 1"
  - name: parsed_brief
    type: file
    required: true
    description: "Original parsed brief from Phase 0"

outputs:
  - path: ".meta-sistema/structure/phases.yaml"
    description: "Phase definitions for target system"
    format: yaml
  - path: ".meta-sistema/structure/gates.yaml"
    description: "Gate definitions between phases"
    format: yaml
  - path: ".meta-sistema/structure/components.yaml"
    description: "Component inventory for target system"
    format: yaml
  - path: ".meta-sistema/structure/architecture.yaml"
    description: "Overall architecture specification"
    format: yaml

validation:
  success-criteria:
    - "Phases defined based on domain type"
    - "Gates defined with checkpoint types"
    - "Components inventory complete"
    - "Architecture approved by user (G2 passed)"

dependencies:
  tasks:
    - classify-domain
  templates:
    - templates/system-output/workflow-template.yaml
  checklists:
    - checklists/gates/g2-architecture.md
  knowledge:
    - knowledge/phase-patterns.yaml
    - knowledge/decomposition-rules.yaml
    - knowledge/principles-reference.md

human_checkpoint: true
checkpoint_type: GO_NO_GO

checkpoints:
  - id: g2-architecture
    type: GO_NO_GO
    after_step: 4
    blocking: true
    message: "Architecture design requires approval before agent generation"
---

# Design System Structure

## Purpose

Transform the domain classification into a concrete architectural blueprint. This task defines the phases, gates, and components that will form the target system's skeleton.

## When to Use

**Use this task when:**
- Phase 1 classification is complete and approved
- Domain type, complexity, and depth are determined
- Ready to design the system's structure

**Do NOT use when:**
- Classification not yet approved
- User wants to modify domain classification
- Already in Phase 3 or later

---

## The Process

```
┌─────────────────────────────────────────────────────────────────┐
│                    DESIGN STRUCTURE FLOW                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  [Classification]──►[Phase Template]──►[Phase Definitions]     │
│                                                                 │
│  [Depth Calc]─────►[Gate Selection]───►[Gate Definitions]      │
│                                                                 │
│  [Requirements]───►[Component Map]────►[Components List]       │
│                                                                 │
│                          │                                      │
│                          ▼                                      │
│              [Architecture Spec]──►[G2: APPROVAL]               │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## Step 1: Select Phase Template

Based on domain type from classification, select the appropriate phase template:

### COGNITIVE Domain Phases
```yaml
phases:
  - id: P0
    name: "Input Processing"
    purpose: "Collect and validate source materials"
    checkpoints: [intake, validation]

  - id: P1
    name: "Analysis"
    purpose: "Deep analysis of source materials"
    checkpoints: [patterns, insights]

  - id: P2
    name: "Synthesis"
    purpose: "Synthesize findings into coherent model"
    checkpoints: [model, review]

  - id: P3
    name: "Generation"
    purpose: "Generate outputs from model"
    checkpoints: [draft, refinement]

  - id: P4
    name: "Validation"
    purpose: "Validate outputs against source"
    checkpoints: [fidelity, quality]
```

### CREATIVE Domain Phases
```yaml
phases:
  - id: P0
    name: "Brief Intake"
    purpose: "Understand creative requirements"

  - id: P1
    name: "Ideation"
    purpose: "Generate creative concepts"

  - id: P2
    name: "Design"
    purpose: "Develop selected concepts"

  - id: P3
    name: "Production"
    purpose: "Create final artifacts"

  - id: P4
    name: "Review"
    purpose: "Quality review and refinement"
```

### TECHNICAL Domain Phases
```yaml
phases:
  - id: P0
    name: "Requirements"
    purpose: "Gather and validate requirements"

  - id: P1
    name: "Architecture"
    purpose: "Design system architecture"

  - id: P2
    name: "Implementation"
    purpose: "Build system components"

  - id: P3
    name: "Integration"
    purpose: "Integrate and test"

  - id: P4
    name: "Deployment"
    purpose: "Deploy and validate"
```

### OPERATIONAL Domain Phases
```yaml
phases:
  - id: P0
    name: "Process Mapping"
    purpose: "Map current processes"

  - id: P1
    name: "Optimization"
    purpose: "Identify optimization opportunities"

  - id: P2
    name: "Automation"
    purpose: "Implement automations"

  - id: P3
    name: "Monitoring"
    purpose: "Setup monitoring and metrics"
```

### HYBRID Domain
Combine phases from primary and secondary types based on classification.

Store selected template in `.meta-sistema/structure/phases.yaml`

---

## Step 2: Define Gates

Based on depth calculation, define gates between phases:

### Gate Types
```yaml
gate_types:
  GO_NO_GO:
    description: "Critical decision point - requires explicit approval"
    use_when: "High risk, irreversible, or expensive operations"
    blocking: true

  REVIEW:
    description: "Quality review - can proceed with modifications"
    use_when: "Intermediate outputs need validation"
    blocking: false

  APPROVAL:
    description: "Final approval before delivery"
    use_when: "End of major phase or final output"
    blocking: true
```

### Gate Placement Rules
```yaml
# From depth_calculation.yaml
depth: MINIMAL
  → gates: [G_final]

depth: LOW
  → gates: [G_mid, G_final]

depth: MEDIUM
  → gates: [G_early, G_mid, G_final]

depth: HIGH
  → gates: [G0, G1, G2, G_final] + domain-specific

depth: MAXIMUM
  → gates: After every phase + critical sub-phases
```

For each gate, define:
```yaml
gates:
  - id: G{N}
    after_phase: P{N}
    type: GO_NO_GO | REVIEW | APPROVAL
    purpose: "What is being validated"
    criteria:
      - "Criterion 1"
      - "Criterion 2"
    on_fail: "What happens if gate fails"
```

Store in `.meta-sistema/structure/gates.yaml`

---

## Step 3: Map Components

Based on domain type and complexity, determine required components:

### Component Inventory Matrix

| Domain Type | Agents | Tasks | Workflows | Templates | Checklists | Knowledge |
|-------------|--------|-------|-----------|-----------|------------|-----------|
| COGNITIVE   | 6-8    | 15-20 | 2-3       | 4-6       | 5-8        | 8-12      |
| CREATIVE    | 4-6    | 10-15 | 2-3       | 6-10      | 3-5        | 4-6       |
| TECHNICAL   | 3-5    | 8-12  | 1-2       | 3-5       | 4-6        | 3-5       |
| OPERATIONAL | 3-4    | 6-10  | 1-2       | 2-4       | 3-5        | 2-4       |
| HYBRID      | Combine based on primary/secondary types              |

For each component type, estimate:
```yaml
components:
  agents:
    count: N
    roles:
      - name: "agent-name"
        purpose: "What this agent does"
        phases: [P0, P1]  # Which phases it operates in

  tasks:
    count: N
    per_phase:
      P0: M
      P1: M
      ...

  templates:
    count: N
    types:
      - "Type 1: purpose"
      - "Type 2: purpose"
```

Store in `.meta-sistema/structure/components.yaml`

---

## Step 4: Compile Architecture

Combine all structure elements into architecture specification:

```yaml
# .meta-sistema/structure/architecture.yaml
architecture:
  metadata:
    domain: "{domain_name}"
    type: "{PRIMARY} + {SECONDARY if HYBRID}"
    complexity: "{level}"
    depth: "{level}"
    generated_at: "{timestamp}"

  structure:
    total_phases: N
    total_gates: M
    total_components: X

  phases:
    - $ref: phases.yaml

  gates:
    - $ref: gates.yaml

  components:
    - $ref: components.yaml

  principles_applied:
    - P1: "Parallelism-First - [how applied]"
    - P2: "State-Externalized - [how applied]"
    - P4: "Checkpoints-Strategic - [how applied]"

  risks:
    - risk: "Description"
      mitigation: "How addressed"

  notes:
    - "Any additional architectural decisions"
```

---

## HUMAN CHECKPOINT: Architecture Approval (G2)

Present architecture summary to user:

```markdown
## SYSTEM ARCHITECTURE

### Overview
- **Domain:** {name}
- **Type:** {type}
- **Complexity:** {level}
- **Depth:** {level}

### Structure
- **Phases:** {N} phases
- **Gates:** {M} checkpoints
- **Components:** {X} total

### Phases
| Phase | Name | Purpose | Gate After |
|-------|------|---------|------------|
| P0 | {name} | {purpose} | {gate} |
| P1 | {name} | {purpose} | {gate} |
...

### Components Breakdown
| Type | Count | Details |
|------|-------|---------|
| Agents | {N} | {brief list} |
| Tasks | {N} | {distribution} |
| Templates | {N} | {types} |
...

### Principles Applied
- P1 (Parallelism): {how}
- P4 (Checkpoints): {how}
...
```

**Use AskUserQuestion tool:**

```yaml
questions:
  - question: "Do you approve this system architecture?"
    header: "Architecture"
    multiSelect: false
    options:
      - label: "Approve"
        description: "Architecture approved, proceed to agent generation"
      - label: "Adjust"
        description: "Modify specific components or structure"
      - label: "Redesign"
        description: "Significant architecture changes needed"
```

---

## Success Criteria Checklist

- [ ] Phase template selected based on domain type
- [ ] Phases customized for specific domain
- [ ] Gates defined with appropriate types
- [ ] Gate criteria specified
- [ ] Component inventory complete
- [ ] Architecture specification compiled
- [ ] User approved architecture (G2 passed)

---

## Error Handling

### Missing Classification
**Symptom:** domain_classification.yaml not found
**Cause:** Phase 1 not complete
**Resolution:** Run classify-domain task first

### Depth Not Calculated
**Symptom:** depth_calculation.yaml not found
**Cause:** Classification incomplete
**Resolution:** Ensure classify-domain completed fully

### Ambiguous Domain Type
**Symptom:** Cannot select phase template
**Cause:** HYBRID domain without clear primary
**Resolution:** Ask user to clarify primary domain type

---

## Notes

- **Phase Templates:** Start with templates, customize for domain
- **Gate Placement:** Follow depth calculation, add domain-specific gates
- **Components:** Use matrix as guide, adjust for complexity
- **Architecture Doc:** Must be complete before proceeding

---

## Related Tasks

- `classify-domain` - Prerequisite: provides classification
- `define-phases` - Sub-task: detailed phase definitions
- `define-agents` - Next: uses architecture for agent design
- `design-workflows` - Uses gates for workflow design
