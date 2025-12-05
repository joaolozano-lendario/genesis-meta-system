---
task-id: generate-workflows
name: "Generate Workflow Files"
purpose: "Generate all workflow definition files for the target system"
version: "1.0.0"
agent: component-generator

workflow-mode: batch
elicit: false
elicitation-type: minimal
user-confirmation-required: false

prerequisites:
  - "Workflow specifications complete"
  - "Output directory exists"

inputs:
  - name: workflows
    type: directory
    required: true
    description: "Workflow specifications from Phase 4"
  - name: agents
    type: file
    required: true
    description: "Agent specifications for references"
  - name: tasks_spec
    type: file
    required: true
    description: "Task specifications for references"

outputs:
  - path: "outputs/systems/{slug}/workflows/"
    description: "Directory with workflow files"
    format: yaml

validation:
  success-criteria:
    - "Main workflow generated"
    - "Phase workflows generated"
    - "No placeholder values"
    - "All references valid"

dependencies:
  tasks:
    - generate-all  # Invoked by
    - design-workflows
  templates:
    - templates/system-output/workflow-template.yaml
  checklists: []
  knowledge:
    - knowledge/workflow-patterns.yaml

human_checkpoint: false
checkpoint_type: null
---

# Generate Workflow Files

## Purpose

Generate all workflow definition files from the workflow specifications. This includes the main orchestration workflow and per-phase sub-workflows.

## When to Use

**Use this task when:**
- Invoked by generate-all
- Workflow specifications are complete
- Output directory exists

**Do NOT use when:**
- Workflows not yet designed
- Modifying single workflow (use edit directly)

---

## The Process

```
┌─────────────────────────────────────────────────────────────────┐
│                    GENERATE WORKFLOWS FLOW                      │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  [Load workflow specs]──►[Generate main-workflow.yaml]         │
│                               │                                 │
│                               ▼                                 │
│                    [For Each Phase]                             │
│                               │                                 │
│                               ▼                                 │
│                    [Generate phase workflow]                    │
│                               │                                 │
│                               ▼                                 │
│                    [Generate workflow-index.yaml]              │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## Main Workflow Structure

```yaml
# workflows/main-workflow.yaml
workflow:
  id: main-workflow
  name: "{System Name} Main Workflow"
  version: "1.0.0"
  description: |
    Primary orchestration workflow for {system}.
    Coordinates all phases from intake to delivery.

  metadata:
    system: "{system_name}"
    domain_type: "{domain_type}"
    total_phases: {N}
    total_gates: {M}

  # Phase execution order
  phases:
    - id: P0
      name: "{Phase 0 Name}"
      workflow_ref: "phase-workflows/P0.yaml"
      primary_agent: "{agent-id}"
      gate_after: G0
      estimated_duration: "{estimate}"

    - id: P1
      name: "{Phase 1 Name}"
      workflow_ref: "phase-workflows/P1.yaml"
      primary_agent: "{agent-id}"
      gate_after: G1
      estimated_duration: "{estimate}"

    # Continue for all phases...

  # Gate definitions
  gates:
    - id: G0
      after_phase: P0
      type: REVIEW
      description: "Validate understanding of domain"
      on_pass: P1
      on_fail: P0

    - id: G1
      after_phase: P1
      type: GO_NO_GO
      description: "Approve domain classification"
      on_pass: P2
      on_fail: ABORT

    # Continue for all gates...

  # Parallel execution opportunities
  parallel_blocks:
    - id: PB1
      after: "{trigger}"
      phases: []  # or sub-phases/tasks that run in parallel
      sync_point: "{sync}"

  # Error handling
  error_handling:
    on_task_error: "pause_and_notify"
    on_gate_fail: "return_to_previous_phase"
    recovery_enabled: true
    checkpoint_on: "gate_pass"

  # Completion
  completion:
    final_gate: G{N}
    outputs:
      - "outputs/systems/{slug}/"
    success_message: "System generation complete"
```

---

## Phase Workflow Structure

```yaml
# workflows/phase-workflows/P{N}.yaml
phase_workflow:
  id: P{N}-workflow
  name: "{Phase Name} Workflow"
  phase: P{N}
  version: "1.0.0"

  metadata:
    purpose: "{Phase purpose}"
    primary_agent: "{agent-id}"
    supporting_agents: ["{agent-id-1}", "{agent-id-2}"]

  # Entry conditions
  entry:
    from_gate: G{N-1}  # null for P0
    receives:
      - name: "{input_name}"
        from: "P{N-1}.outputs.{output_name}"
    preconditions:
      - "{Condition that must be true}"

  # Sub-phase execution
  sub_phases:
    - id: P{N}.1
      name: "{Sub-phase 1 Name}"
      tasks:
        - id: "{task-id-1}"
          parallel: false
        - id: "{task-id-2}"
          parallel: true
          parallel_with: ["{task-id-3}"]
      checkpoint: null  # or internal

    - id: P{N}.2
      name: "{Sub-phase 2 Name}"
      tasks:
        - id: "{task-id-4}"
      checkpoint: "internal"

  # Exit conditions
  exit:
    to_gate: G{N}
    produces:
      - name: "{output_name}"
        path: "{output_path}"
    postconditions:
      - "{Condition that must be true after}"

  # Handoff to next phase
  handoff:
    to_phase: P{N+1}
    to_agent: "{next-agent-id}"
    data:
      - "{data_item_1}"
      - "{data_item_2}"
```

---

## Workflow Index Structure

```yaml
# workflows/workflow-index.yaml
workflow_index:
  main: main-workflow.yaml

  phase_workflows:
    P0: phase-workflows/P0.yaml
    P1: phase-workflows/P1.yaml
    P2: phase-workflows/P2.yaml
    # Continue for all phases...

  statistics:
    total_phases: {N}
    total_gates: {M}
    total_tasks: {X}
    parallel_blocks: {Y}

  navigation:
    start: P0
    end: P{N}
    critical_path:
      - P0 → G0 → P1 → G1 → ...
```

---

## Generation Process

### Step 1: Load Workflow Specifications
```python
def load_workflow_specs(workflow_dir):
    main = yaml.load(f"{workflow_dir}/main-workflow.yaml")
    phases = {}
    for phase_file in glob(f"{workflow_dir}/phase-workflows/*.yaml"):
        phase = yaml.load(phase_file)
        phases[phase.phase] = phase
    return main, phases
```

### Step 2: Generate Main Workflow
```python
def generate_main_workflow(spec, agents, tasks, template):
    content = template.render({
        'SYSTEM_NAME': spec.metadata.system,
        'DOMAIN_TYPE': spec.metadata.domain_type,
        'PHASES': generate_phase_entries(spec.phases, agents),
        'GATES': generate_gate_entries(spec.gates),
        'PARALLEL_BLOCKS': spec.parallel_blocks,
        'ERROR_HANDLING': spec.error_handling,
        'COMPLETION': spec.completion
    })
    return content
```

### Step 3: Generate Phase Workflows
```python
def generate_phase_workflows(phase_specs, tasks, template):
    workflows = {}
    for phase_id, spec in phase_specs.items():
        content = template.render({
            'PHASE_ID': phase_id,
            'PHASE_NAME': spec.name,
            'AGENT': spec.metadata.primary_agent,
            'ENTRY': spec.entry,
            'SUB_PHASES': generate_subphases(spec.sub_phases, tasks),
            'EXIT': spec.exit,
            'HANDOFF': spec.handoff
        })
        workflows[phase_id] = content
    return workflows
```

### Step 4: Write Workflow Files
```python
def write_workflow_files(main, phases, output_dir):
    # Main workflow
    write(f"{output_dir}/workflows/main-workflow.yaml", main)

    # Phase workflows
    mkdir(f"{output_dir}/workflows/phase-workflows")
    for phase_id, content in phases.items():
        write(f"{output_dir}/workflows/phase-workflows/{phase_id}.yaml", content)

    # Index
    index = generate_workflow_index(main, phases)
    write(f"{output_dir}/workflows/workflow-index.yaml", index)
```

---

## Reference Validation

Ensure all references are valid:

```yaml
validation_checks:
  agent_references:
    - Check: "All primary_agent values exist in agents.yaml"
    - Check: "All supporting_agents exist in agents.yaml"

  task_references:
    - Check: "All task IDs in sub_phases exist in tasks_spec.yaml"
    - Check: "Parallel task references are valid"

  gate_references:
    - Check: "All gate IDs are unique"
    - Check: "Gate phases match actual phases"

  phase_references:
    - Check: "All on_pass/on_fail phases exist"
    - Check: "Handoff phases exist"
```

---

## Success Criteria Checklist

- [ ] main-workflow.yaml generated
- [ ] All phase workflows generated
- [ ] workflow-index.yaml generated
- [ ] No placeholder values
- [ ] All agent references valid
- [ ] All task references valid
- [ ] All gate references valid
- [ ] Phase sequence is correct
- [ ] Parallel blocks defined

---

## Error Handling

### Missing Phase Specification
**Symptom:** Phase workflow spec not found
**Cause:** Phase missing from Phase 4 output
**Resolution:** Complete Phase 4, retry

### Invalid Agent Reference
**Symptom:** Workflow references non-existent agent
**Cause:** Agent removed or renamed
**Resolution:** Update references, regenerate

### Broken Gate Chain
**Symptom:** Gate on_pass/on_fail leads nowhere
**Cause:** Invalid phase reference
**Resolution:** Fix gate definitions, regenerate

---

## Notes

- **Parallel Safe:** Can run in parallel with generate-agents, generate-tasks
- **Reference Integrity:** Critical for workflow execution
- **YAML Validity:** All output must be valid YAML

---

## Related Tasks

- `generate-all` - Parent: invokes this task
- `design-workflows` - Prerequisite: provides specifications
- `generate-agents` - Parallel: can run together
- `generate-tasks` - Parallel: can run together
