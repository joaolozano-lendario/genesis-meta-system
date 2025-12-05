---
task-id: define-phases
name: "Define Phase Details"
purpose: "Expand phase definitions with sub-phases and detailed specifications"
version: "1.0.0"
agent: system-architect

workflow-mode: batch
elicit: false
elicitation-type: minimal
user-confirmation-required: false

prerequisites:
  - "design-structure task complete"
  - "phases.yaml exists"

inputs:
  - name: phases
    type: file
    required: true
    description: "Phase definitions from design-structure"
  - name: depth_calculation
    type: file
    required: true
    description: "Depth calculation from classification"
  - name: domain_classification
    type: file
    required: true
    description: "Domain type for phase customization"

outputs:
  - path: ".meta-sistema/structure/phase-details/"
    description: "Directory with detailed phase specifications"
    format: yaml
  - path: ".meta-sistema/structure/sub_phases.yaml"
    description: "Sub-phase definitions per phase"
    format: yaml

validation:
  success-criteria:
    - "Each phase has detailed specification"
    - "Sub-phases defined according to depth"
    - "Entry/exit criteria for each phase"
    - "Dependencies between phases mapped"

dependencies:
  tasks:
    - design-structure
  templates: []
  checklists: []
  knowledge:
    - knowledge/phase-patterns.yaml
    - knowledge/decomposition-rules.yaml

human_checkpoint: false
checkpoint_type: null
---

# Define Phase Details

## Purpose

Expand the high-level phase definitions into detailed specifications including sub-phases, entry/exit criteria, and dependencies. This is an internal task that runs automatically after structure design.

## When to Use

**Use this task when:**
- design-structure task is complete
- phases.yaml exists with high-level phases
- Ready to add detailed specifications

**Do NOT use when:**
- Structure not yet designed
- Architecture not approved
- Manual phase definition needed

---

## The Process

```
┌─────────────────────────────────────────────────────────────────┐
│                    DEFINE PHASES FLOW                           │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  [phases.yaml]───►[For Each Phase]──►[Phase Detail Spec]       │
│                          │                                      │
│  [depth_calc]────────────┤                                      │
│                          │                                      │
│  [domain_type]───────────┴──►[Sub-Phase Generation]            │
│                                      │                          │
│                                      ▼                          │
│                          [sub_phases.yaml]                      │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## Step 1: Load Phase Definitions

Read phases.yaml and determine detail level needed:

```yaml
# Input: phases.yaml
phases:
  - id: P0
    name: "Phase Name"
    purpose: "Phase purpose"

# Determine sub-phase count from depth
depth_to_subphases:
  MINIMAL: 1-2
  LOW: 2-3
  MEDIUM: 3-4
  HIGH: 5-7
  MAXIMUM: 8+
```

---

## Step 2: Generate Sub-Phases

For each phase, generate sub-phases based on domain type:

### Sub-Phase Generation Rules

**COGNITIVE Domain Sub-Phases:**
```yaml
# Pattern for analysis phases
sub_phases:
  - collection    # Gather relevant data
  - extraction    # Extract key information
  - analysis      # Analyze patterns
  - synthesis     # Combine insights
  - validation    # Verify accuracy
```

**CREATIVE Domain Sub-Phases:**
```yaml
# Pattern for creative phases
sub_phases:
  - inspiration   # Research and inspiration
  - ideation      # Generate ideas
  - selection     # Choose direction
  - development   # Develop concept
  - refinement    # Polish output
```

**TECHNICAL Domain Sub-Phases:**
```yaml
# Pattern for technical phases
sub_phases:
  - specification # Define requirements
  - design        # Design solution
  - implementation # Build solution
  - testing       # Verify functionality
  - documentation # Document solution
```

**OPERATIONAL Domain Sub-Phases:**
```yaml
# Pattern for operational phases
sub_phases:
  - mapping       # Map current state
  - analysis      # Analyze for optimization
  - design        # Design improvement
  - implementation # Implement change
  - monitoring    # Monitor results
```

Generate sub-phases for each phase and store:

```yaml
# .meta-sistema/structure/sub_phases.yaml
sub_phases:
  P0:
    count: N
    items:
      - id: P0.1
        name: "Sub-phase name"
        purpose: "What this sub-phase achieves"
        duration: "estimated effort"

  P1:
    count: M
    items:
      - id: P1.1
        name: "Sub-phase name"
        ...
```

---

## Step 3: Define Entry/Exit Criteria

For each phase and sub-phase, define clear entry and exit criteria:

```yaml
# .meta-sistema/structure/phase-details/P0.yaml
phase:
  id: P0
  name: "Phase Name"
  purpose: "Phase purpose"

  entry_criteria:
    - "What must be true to enter this phase"
    - "Prerequisites satisfied"
    - "Required inputs available"

  exit_criteria:
    - "What must be true to exit this phase"
    - "Outputs generated"
    - "Quality criteria met"

  sub_phases:
    - id: P0.1
      name: "Sub-phase name"
      entry_criteria:
        - "Sub-phase entry condition"
      exit_criteria:
        - "Sub-phase exit condition"
      outputs:
        - "What this sub-phase produces"

  dependencies:
    requires: []  # Phases/sub-phases that must complete first
    enables: [P1]  # Phases/sub-phases this enables

  parallel_opportunities:
    - "Sub-phases that can run in parallel"
```

---

## Step 4: Map Dependencies

Create dependency graph between phases and sub-phases:

```yaml
# .meta-sistema/structure/phase-dependencies.yaml
dependencies:
  graph:
    P0:
      depends_on: []
      enables: [P1]

    P1:
      depends_on: [P0]
      enables: [P2, P3]  # Can enable multiple phases in parallel

    P2:
      depends_on: [P1]
      enables: [P4]

    P3:
      depends_on: [P1]
      enables: [P4]

    P4:
      depends_on: [P2, P3]  # Waits for both
      enables: []

  parallel_blocks:
    - phases: [P2, P3]
      reason: "Independent processing paths"

  critical_path:
    - P0 → P1 → P2 → P4  # Longest path
```

---

## Step 5: Generate Phase Detail Files

Create detailed specification file for each phase:

```
.meta-sistema/structure/phase-details/
├── P0.yaml
├── P1.yaml
├── P2.yaml
├── P3.yaml
└── P4.yaml
```

Each file contains:
- Phase metadata
- Sub-phases with details
- Entry/exit criteria
- Dependencies
- Parallel opportunities
- Agent assignments (placeholder for Phase 3)
- Task assignments (placeholder for Phase 5)

---

## Success Criteria Checklist

- [ ] All phases have detailed specifications
- [ ] Sub-phases generated based on depth
- [ ] Entry/exit criteria defined for all phases
- [ ] Dependencies mapped between phases
- [ ] Parallel opportunities identified
- [ ] Phase detail files created

---

## Error Handling

### Invalid Depth Level
**Symptom:** Unknown depth level in calculation
**Cause:** Invalid depth_calculation.yaml
**Resolution:** Use MEDIUM as default, flag for review

### Circular Dependencies
**Symptom:** Dependency loop detected
**Cause:** Invalid phase ordering
**Resolution:** Review phase design, remove circular reference

### Too Many Sub-Phases
**Symptom:** Sub-phases exceed recommended count
**Cause:** Complexity too high
**Resolution:** Flag for review, consider reducing scope

---

## Notes

- **Automatic Task:** Runs without user intervention
- **Consistency:** All phases follow same detail template
- **P1 Applied:** Look for parallel opportunities
- **Dependencies:** Critical for workflow generation

---

## Related Tasks

- `design-structure` - Prerequisite: provides phases.yaml
- `define-agents` - Uses phase details for agent assignment
- `design-workflows` - Uses dependencies for flow design
- `define-tasks` - Uses sub-phases for task generation
