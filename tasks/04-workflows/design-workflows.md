---
task-id: design-workflows
name: "Design System Workflows"
purpose: "Create orchestration workflows that connect phases, agents, and tasks"
version: "1.0.0"
agent: system-architect

workflow-mode: batch
elicit: false
elicitation-type: minimal
user-confirmation-required: false

prerequisites:
  - "Phase 3 Agents complete (G3 passed)"
  - "agents.yaml exists"
  - "agent-phase-map.yaml exists"
  - "agent-handoffs.yaml exists"

inputs:
  - name: architecture
    type: file
    required: true
    description: "Architecture specification"
  - name: phases
    type: file
    required: true
    description: "Phase definitions with sub-phases"
  - name: agents
    type: file
    required: true
    description: "Agent specifications"
  - name: agent_phase_map
    type: file
    required: true
    description: "Agent to phase mapping"
  - name: agent_handoffs
    type: file
    required: true
    description: "Agent handoff definitions"
  - name: gates
    type: file
    required: true
    description: "Gate definitions from structure"

outputs:
  - path: ".meta-sistema/workflows/main-workflow.yaml"
    description: "Primary orchestration workflow"
    format: yaml
  - path: ".meta-sistema/workflows/phase-workflows/"
    description: "Per-phase detailed workflows"
    format: yaml
  - path: ".meta-sistema/workflows/parallel-blocks.yaml"
    description: "Parallel execution specifications"
    format: yaml

validation:
  success-criteria:
    - "Main workflow covers all phases"
    - "Phase workflows connect to main"
    - "Gates integrated at correct points"
    - "Parallel blocks identified"
    - "Handoffs aligned with agent specs"

dependencies:
  tasks:
    - define-agents
    - design-structure
    - define-phases
  templates:
    - templates/system-output/workflow-template.yaml
  checklists: []
  knowledge:
    - knowledge/workflow-patterns.yaml
    - knowledge/principles-reference.md
    - knowledge/task-tool-patterns.yaml

human_checkpoint: false
checkpoint_type: null
---

# Design System Workflows

## Purpose

Create the orchestration logic that ties phases, agents, and tasks together into executable workflows. This task generates the main workflow and per-phase sub-workflows, including gate integration and parallel execution blocks.

## When to Use

**Use this task when:**
- Phase 3 agent design is complete
- All agents are defined with handoffs
- Ready to design orchestration

**Do NOT use when:**
- Agents not yet defined
- Architecture not approved
- Workflow modification needed (use modify-workflow)

---

## The Process

```
┌─────────────────────────────────────────────────────────────────┐
│                    DESIGN WORKFLOWS FLOW                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  [Phases]───┬───►[Main Workflow Skeleton]                      │
│             │                                                   │
│  [Agents]───┤                                                   │
│             │                                                   │
│  [Gates]────┴───►[Gate Integration]                            │
│                                                                 │
│  [Phase-Map]────►[Per-Phase Workflows]                         │
│                                                                 │
│  [Dependencies]─►[Parallel Block Identification]               │
│                                                                 │
│                          │                                      │
│                          ▼                                      │
│              [Complete Workflow Package]                        │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## Step 1: Create Main Workflow Skeleton

Build the primary orchestration workflow:

```yaml
# .meta-sistema/workflows/main-workflow.yaml
workflow:
  id: main-workflow
  name: "{System Name} Main Workflow"
  version: "1.0.0"
  description: "Primary orchestration workflow for {system}"

  metadata:
    domain: "{domain_name}"
    type: "{domain_type}"
    total_phases: N
    total_gates: M
    estimated_duration: "{estimate}"

  # Phase sequence
  phases:
    - phase: P0
      name: "{Phase 0 Name}"
      workflow: "phase-workflows/P0.yaml"
      agent: "{primary_agent}"
      gate_after: G0
      parallel_with: []

    - phase: P1
      name: "{Phase 1 Name}"
      workflow: "phase-workflows/P1.yaml"
      agent: "{primary_agent}"
      gate_after: G1
      parallel_with: []

    # Continue for all phases...

  # Gate definitions (inline summary)
  gates:
    - id: G0
      after_phase: P0
      type: REVIEW
      checkpoint: "Understanding validated"

    - id: G1
      after_phase: P1
      type: GO_NO_GO
      checkpoint: "Classification approved"

    # Continue for all gates...

  # Parallel execution opportunities
  parallel_blocks:
    - id: PB1
      phases: []  # Will be populated in Step 4
      trigger: "After {phase}"

  # Error handling
  on_error:
    default: "pause_and_notify"
    critical_phases: [P0, P7, P8]
    recovery_point: "last_successful_gate"

  # Completion
  on_complete:
    outputs:
      - "outputs/systems/{slug}/"
    notification: "System generation complete"
    final_gate: G8
```

---

## Step 2: Generate Per-Phase Workflows

For each phase, create detailed workflow:

```yaml
# .meta-sistema/workflows/phase-workflows/P{N}.yaml
phase_workflow:
  id: P{N}-workflow
  name: "{Phase N Name} Workflow"
  phase: P{N}
  version: "1.0.0"

  # Agent assignment
  agents:
    primary: "{primary_agent_id}"
    supporting:
      - "{supporting_agent_1}"
      - "{supporting_agent_2}"

  # Entry from previous phase
  entry:
    from_phase: P{N-1}
    from_gate: G{N-1}
    receives:
      - file: "{input_file_1}"
        from: "{source}"
      - file: "{input_file_2}"
        from: "{source}"
    preconditions:
      - "Condition 1 that must be true"
      - "Condition 2 that must be true"

  # Sub-phase sequence
  sub_phases:
    - id: P{N}.1
      name: "{Sub-phase 1 Name}"
      tasks:
        - task_id: "{task-1}"
          parallel: false
        - task_id: "{task-2}"
          parallel: true
          parallel_with: ["{task-3}"]
      checkpoint: null  # or internal checkpoint

    - id: P{N}.2
      name: "{Sub-phase 2 Name}"
      tasks:
        - task_id: "{task-4}"
      checkpoint: "internal"

    # Continue for all sub-phases...

  # Exit to next phase
  exit:
    to_phase: P{N+1}
    to_gate: G{N}
    produces:
      - file: "{output_file_1}"
        destination: "{target}"
      - file: "{output_file_2}"
        destination: "{target}"
    postconditions:
      - "Condition 1 that must be true after phase"
      - "Condition 2 that must be true after phase"

  # Handoff to next agent
  handoff:
    from_agent: "{current_primary}"
    to_agent: "{next_primary}"
    protocol: |
      ## HANDOFF: {from} → {to}
      {handoff_content}
```

### Phase Workflow Generation Rules

1. **Entry Mapping:**
   - Map inputs from previous phase outputs
   - Include gate requirements

2. **Sub-Phase Sequencing:**
   - Order sub-phases by dependencies
   - Identify parallel opportunities

3. **Task Assignment:**
   - Assign tasks to sub-phases
   - Mark parallel tasks

4. **Exit Mapping:**
   - Map outputs to next phase inputs
   - Include gate criteria

---

## Step 3: Integrate Gates

For each gate, define integration point:

```yaml
# Gate integration in workflow
gates_integration:
  G0:
    triggered_after: "P0.exit"
    type: REVIEW
    pattern: |
      Use AskUserQuestion:
      - question: "Is my understanding of your domain correct?"
        header: "Understanding"
        options:
          - label: "Correct"
            description: "Proceed to classification"
          - label: "Adjust"
            description: "Clarify specific aspects"
          - label: "Wrong"
            description: "Significant misunderstanding"

    on_pass: "Continue to P1"
    on_fail: "Return to P0.1"
    on_adjust: "Modify specific items, re-validate"

  G1:
    triggered_after: "P1.exit"
    type: GO_NO_GO
    pattern: |
      Use AskUserQuestion:
      - question: "Do you approve this domain classification?"
        header: "Classification"
        options:
          - label: "Approve"
            description: "Proceed to structure design"
          - label: "Adjust"
            description: "Modify classification"
          - label: "Reject"
            description: "Re-analyze"

    on_pass: "Continue to P2"
    on_fail: "Abort or restart from P0"
    on_adjust: "Modify and re-present"

  # Continue for all gates...
```

---

## Step 4: Identify Parallel Blocks

Analyze dependencies to find parallel execution opportunities:

```yaml
# .meta-sistema/workflows/parallel-blocks.yaml
parallel_analysis:
  methodology: |
    Apply P1 (Parallelism-First):
    1. Identify tasks with no dependencies on each other
    2. Group into parallel blocks
    3. Define synchronization points

  blocks:
    # Phase-level parallelism
    - id: PB-phase-level
      description: "Phases that can run in parallel"
      phases: []  # Typically none - phases are sequential
      trigger: null
      sync_point: null

    # Sub-phase level parallelism
    - id: PB-subphase-{N}
      description: "Sub-phases within P{N} that can run in parallel"
      sub_phases:
        - P{N}.2
        - P{N}.3
      trigger: "After P{N}.1 complete"
      sync_point: "Before P{N}.4"

    # Task-level parallelism
    - id: PB-tasks-{phase}-{subphase}
      description: "Tasks within sub-phase that can run in parallel"
      tasks:
        - task-a
        - task-b
        - task-c
      trigger: "Sub-phase start"
      sync_point: "All tasks complete"

  # Parallelism patterns from task-tool-patterns.yaml
  task_tool_patterns:
    phase_0_1:
      parallel: false
      reason: "Sequential interpretation and classification"

    phase_2_structure:
      parallel: true
      tasks: ["design-phases", "design-gates"]
      pattern: "Task tool with multiple subagent calls"

    phase_6_support:
      parallel: true
      tasks: ["create-templates", "create-checklists", "create-knowledge"]
      pattern: "Independent artifact generation"

    phase_7_generation:
      parallel: true
      tasks: ["generate-agents", "generate-tasks", "generate-workflows"]
      pattern: "Independent file generation"
```

### Parallel Block Identification Rules

```python
def identify_parallel_blocks(phases, tasks):
    blocks = []

    for phase in phases:
        # Check sub-phase dependencies
        independent = find_independent_subphases(phase.sub_phases)
        if len(independent) > 1:
            blocks.append(ParallelBlock(
                type="subphase",
                items=independent,
                phase=phase.id
            ))

        # Check task dependencies within sub-phases
        for sub_phase in phase.sub_phases:
            independent_tasks = find_independent_tasks(sub_phase.tasks)
            if len(independent_tasks) > 1:
                blocks.append(ParallelBlock(
                    type="task",
                    items=independent_tasks,
                    sub_phase=sub_phase.id
                ))

    return blocks
```

---

## Step 5: Compile Workflow Package

Combine all workflow components:

```
.meta-sistema/workflows/
├── main-workflow.yaml          # Primary orchestration
├── phase-workflows/
│   ├── P0.yaml                 # Phase 0 detailed workflow
│   ├── P1.yaml                 # Phase 1 detailed workflow
│   ├── P2.yaml                 # Phase 2 detailed workflow
│   ├── P3.yaml                 # Phase 3 detailed workflow
│   ├── P4.yaml                 # Phase 4 detailed workflow
│   └── ...                     # Additional phases as needed
├── parallel-blocks.yaml        # Parallel execution specs
└── workflow-index.yaml         # Index of all workflows
```

### Workflow Index

```yaml
# .meta-sistema/workflows/workflow-index.yaml
workflow_index:
  main: main-workflow.yaml
  phases:
    P0: phase-workflows/P0.yaml
    P1: phase-workflows/P1.yaml
    P2: phase-workflows/P2.yaml
    # ...
  parallel: parallel-blocks.yaml

  statistics:
    total_phases: N
    total_sub_phases: M
    total_gates: X
    parallel_blocks: Y
    estimated_tasks: Z
```

---

## Success Criteria Checklist

- [ ] Main workflow created with all phases
- [ ] Per-phase workflows generated
- [ ] Gates integrated at correct points
- [ ] Parallel blocks identified (P1 applied)
- [ ] Entry/exit conditions defined
- [ ] Handoffs aligned with agent specs
- [ ] Workflow index created

---

## Error Handling

### Missing Agent Assignment
**Symptom:** Phase without primary agent
**Cause:** Incomplete agent-phase-map
**Resolution:** Assign agent from agent-phase-map.yaml

### Broken Handoff Chain
**Symptom:** Exit of phase doesn't connect to entry of next
**Cause:** Mismatched outputs/inputs
**Resolution:** Align phase exit outputs with next phase entry inputs

### Invalid Gate Reference
**Symptom:** Gate referenced but not defined
**Cause:** Gate not in gates.yaml
**Resolution:** Add gate definition or remove reference

### Circular Dependencies
**Symptom:** Phase depends on itself or later phase
**Cause:** Invalid dependency chain
**Resolution:** Review and fix dependency order

---

## Notes

- **P1 Applied:** Parallel blocks identified at all levels
- **P2 Applied:** All state in YAML files
- **P4 Applied:** Gates at strategic decision points
- **Consistency:** All workflows follow same structure

---

## Related Tasks

- `define-agents` - Prerequisite: provides agents and handoffs
- `define-phases` - Prerequisite: provides phase details
- `define-tasks` - Uses workflows for task placement
- `generate-workflows` - Uses specs to generate workflow files
