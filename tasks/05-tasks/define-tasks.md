---
task-id: define-tasks
name: "Define System Tasks"
purpose: "Specify all executable tasks for the target system"
version: "1.0.0"
agent: component-generator

workflow-mode: batch
elicit: false
elicitation-type: minimal
user-confirmation-required: false

prerequisites:
  - "Phase 4 Workflows complete"
  - "main-workflow.yaml exists"
  - "phase-workflows/*.yaml exist"
  - "agents.yaml exists"

inputs:
  - name: workflows
    type: file
    required: true
    description: "Workflow specifications from Phase 4"
  - name: agents
    type: file
    required: true
    description: "Agent specifications from Phase 3"
  - name: phases
    type: file
    required: true
    description: "Phase definitions from Phase 2"
  - name: domain_classification
    type: file
    required: true
    description: "Domain type for task patterns"

outputs:
  - path: ".meta-sistema/tasks/tasks_spec.yaml"
    description: "Complete task specifications"
    format: yaml
  - path: ".meta-sistema/tasks/task-agent-map.yaml"
    description: "Task to agent mapping"
    format: yaml
  - path: ".meta-sistema/tasks/task-dependencies.yaml"
    description: "Task dependency graph"
    format: yaml
  - path: ".meta-sistema/tasks/elicitation-tasks.yaml"
    description: "Tasks requiring human interaction"
    format: yaml

validation:
  success-criteria:
    - "All workflow steps have corresponding tasks"
    - "Each task assigned to an agent"
    - "Input/output chains complete"
    - "Elicitation tasks identified"
    - "Dependencies form valid DAG"

dependencies:
  tasks:
    - design-workflows
    - define-agents
    - define-phases
  templates:
    - templates/system-output/task-template.md
  checklists: []
  knowledge:
    - knowledge/task-patterns.yaml
    - knowledge/elicitation-patterns.yaml
    - knowledge/principles-reference.md

human_checkpoint: false
checkpoint_type: null
---

# Define System Tasks

## Purpose

Transform workflow specifications into executable task definitions. Each task is a discrete unit of work with clear inputs, outputs, agent assignment, and execution mode. This task ensures complete coverage of all workflow steps.

## When to Use

**Use this task when:**
- Phase 4 workflow design is complete
- All workflows specified with steps
- Ready to define executable tasks

**Do NOT use when:**
- Workflows not yet designed
- Agent assignments not complete
- Task modification needed (use modify-tasks)

---

## The Process

```
┌─────────────────────────────────────────────────────────────────┐
│                    DEFINE TASKS FLOW                            │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  [Workflows]───►[Extract Steps]──►[Task Skeleton]              │
│                                                                 │
│  [Agents]──────►[Agent Assignment]──►[Task + Agent]            │
│                                                                 │
│  [Domain Type]─►[Task Patterns]──►[Task Details]               │
│                                                                 │
│                          │                                      │
│  [Elicitation Needs]─────┤                                      │
│                          │                                      │
│  [Dependencies]──────────┴──►[Complete Task Specs]             │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## Step 1: Extract Workflow Steps

Parse workflows to identify all steps needing tasks:

```python
def extract_steps(workflows):
    tasks = []

    for phase_workflow in workflows:
        for sub_phase in phase_workflow.sub_phases:
            for step in sub_phase.steps:
                tasks.append({
                    'phase': phase_workflow.phase,
                    'sub_phase': sub_phase.id,
                    'step': step.id,
                    'name': step.name,
                    'purpose': step.purpose
                })

    return tasks
```

Generate initial task list:

```yaml
# Task extraction from workflows
extracted_tasks:
  P0:
    - step: P0.1.1
      name: "Parse Domain Brief"
      purpose: "Extract structured data from brief"

    - step: P0.1.2
      name: "Identify Gaps"
      purpose: "Find missing or ambiguous information"

    - step: P0.2.1
      name: "Elicit Clarifications"
      purpose: "Gather missing information from user"

  P1:
    - step: P1.1.1
      name: "Analyze Domain Type"
      purpose: "Determine domain classification"

    # Continue for all phases...
```

---

## Step 2: Assign Agents to Tasks

Map each task to its executing agent:

```yaml
# .meta-sistema/tasks/task-agent-map.yaml
task_agent_map:
  # Phase 0 tasks
  parse-domain-brief:
    agent: domain-analyst
    role: primary
    reason: "Domain analysis expertise"

  identify-gaps:
    agent: domain-analyst
    role: primary
    reason: "Gap identification requires domain knowledge"

  elicit-clarifications:
    agent: domain-analyst
    role: primary
    reason: "User interaction for domain clarification"

  # Phase 1 tasks
  analyze-domain-type:
    agent: domain-analyst
    role: primary
    reason: "Classification expertise"

  # Phase 2 tasks
  design-structure:
    agent: system-architect
    role: primary
    reason: "Architecture design expertise"

  # Continue for all tasks...

agent_workload:
  domain-analyst:
    tasks: [parse-domain-brief, identify-gaps, elicit-clarifications, analyze-domain-type]
    phases: [P0, P1]

  system-architect:
    tasks: [design-structure, define-phases, define-agents, design-workflows]
    phases: [P2, P3, P4]

  component-generator:
    tasks: [define-tasks, create-templates, generate-all, ...]
    phases: [P5, P6, P7]

  system-validator:
    tasks: [validate-system, validate-completeness, ...]
    phases: [P8]
```

---

## Step 3: Define Task Specifications

For each task, create detailed specification:

```yaml
# .meta-sistema/tasks/tasks_spec.yaml
tasks:
  # Task ID follows pattern: {verb}-{noun}
  - id: parse-domain-brief
    name: "Parse Domain Brief"
    version: "1.0.0"
    phase: P0
    sub_phase: P0.1
    agent: domain-analyst

    # Execution mode
    mode:
      workflow: interactive
      elicit: false
      user_confirmation: false

    # What this task does
    purpose: "Extract structured data from raw domain brief"
    description: |
      Parse the user-provided domain brief (YAML, Markdown, or text)
      and extract all relevant fields into a structured format.

    # Inputs
    inputs:
      - name: domain_brief
        type: file
        required: true
        format: yaml | md | text
        description: "Raw domain brief from user"

    # Outputs
    outputs:
      - name: parsed_brief
        path: ".meta-sistema/interpret/parsed_brief.yaml"
        format: yaml
        description: "Structured parsed brief"

    # What makes this task successful
    success_criteria:
      - "All required fields extracted"
      - "YAML is valid and parseable"
      - "No placeholder values remain"

    # Other tasks this depends on
    dependencies:
      tasks: []  # First task, no dependencies
      inputs: [domain_brief]

    # Tasks that depend on this
    enables:
      tasks: [identify-gaps, analyze-domain-type]

    # Error handling
    on_error:
      strategy: "prompt_user"
      fallback: "request_formatted_brief"

  - id: identify-gaps
    name: "Identify Gaps"
    version: "1.0.0"
    phase: P0
    sub_phase: P0.1
    agent: domain-analyst

    mode:
      workflow: batch
      elicit: false
      user_confirmation: false

    purpose: "Find missing or ambiguous information in brief"

    inputs:
      - name: parsed_brief
        type: file
        required: true
        from_task: parse-domain-brief

    outputs:
      - name: gaps_identified
        path: ".meta-sistema/interpret/gaps_identified.yaml"
        format: yaml

    success_criteria:
      - "All gaps identified with severity"
      - "Clarification questions prepared"

    dependencies:
      tasks: [parse-domain-brief]

    enables:
      tasks: [elicit-clarifications]

  # Continue for all tasks...
```

### Task Specification Rules

1. **ID Pattern:** `{verb}-{noun}` (e.g., `parse-brief`, `design-structure`)
2. **Unique IDs:** No duplicates across entire system
3. **Clear Inputs/Outputs:** Every task has defined I/O
4. **Agent Assignment:** Every task has one primary agent
5. **Dependencies:** Form valid DAG (no cycles)

---

## Step 4: Identify Elicitation Tasks

Flag tasks requiring human interaction:

```yaml
# .meta-sistema/tasks/elicitation-tasks.yaml
elicitation_tasks:
  # Tasks with elicit: true
  - task_id: elicit-clarifications
    phase: P0
    checkpoint_type: null  # Internal elicitation
    elicitation_purpose: "Gather missing information"
    pattern: clarification
    questions:
      - "What should this system be called?"
      - "What is the primary purpose?"

  - task_id: validate-understanding
    phase: P0
    checkpoint_type: REVIEW
    elicitation_purpose: "Confirm understanding"
    pattern: review
    questions:
      - "Is my understanding correct?"

  - task_id: approve-classification
    phase: P1
    checkpoint_type: GO_NO_GO
    elicitation_purpose: "Approve domain classification"
    pattern: go_no_go
    questions:
      - "Do you approve this classification?"

  - task_id: approve-architecture
    phase: P2
    checkpoint_type: GO_NO_GO
    elicitation_purpose: "Approve system architecture"
    pattern: go_no_go
    questions:
      - "Do you approve this architecture?"

  - task_id: review-agents
    phase: P3
    checkpoint_type: REVIEW
    elicitation_purpose: "Review agent design"
    pattern: review
    questions:
      - "Are these agents appropriate?"

  - task_id: approve-delivery
    phase: P8
    checkpoint_type: APPROVAL
    elicitation_purpose: "Final delivery approval"
    pattern: go_no_go
    questions:
      - "Do you approve this system for delivery?"

# Summary
summary:
  total_tasks: N
  elicitation_tasks: M
  percentage: "{M/N * 100}%"

  by_checkpoint_type:
    GO_NO_GO: X
    REVIEW: Y
    APPROVAL: Z
    internal: W
```

---

## Step 5: Build Dependency Graph

Create complete dependency map:

```yaml
# .meta-sistema/tasks/task-dependencies.yaml
dependencies:
  # Dependency graph
  graph:
    # Phase 0
    parse-domain-brief:
      depends_on: []
      enables: [identify-gaps]

    identify-gaps:
      depends_on: [parse-domain-brief]
      enables: [elicit-clarifications]

    elicit-clarifications:
      depends_on: [identify-gaps]
      enables: [validate-understanding]

    validate-understanding:
      depends_on: [elicit-clarifications]
      enables: [classify-domain]

    # Phase 1
    classify-domain:
      depends_on: [validate-understanding]
      enables: [design-structure]

    # Phase 2
    design-structure:
      depends_on: [classify-domain]
      enables: [define-phases, define-agents]

    define-phases:
      depends_on: [design-structure]
      enables: [design-workflows]

    # Continue for all tasks...

  # Parallel opportunities (from dependency analysis)
  parallel_blocks:
    - tasks: [define-phases, define-agents]
      after: design-structure
      reason: "Independent operations on structure"

    - tasks: [create-templates, create-checklists, create-knowledge]
      after: define-tasks
      reason: "Independent support file generation"

    - tasks: [generate-agents, generate-tasks, generate-workflows]
      after: [create-templates]
      reason: "Independent file generation"

  # Critical path
  critical_path:
    - parse-domain-brief
    - identify-gaps
    - elicit-clarifications
    - validate-understanding
    - classify-domain
    - design-structure
    - define-agents
    - design-workflows
    - define-tasks
    - generate-all
    - validate-system

  # Validation
  validation:
    is_dag: true  # No cycles
    orphan_tasks: []  # All tasks connected
    unreachable_tasks: []  # All tasks reachable from start
```

---

## Step 6: Generate Task Index

Create index for task discovery:

```yaml
# .meta-sistema/tasks/task-index.yaml
task_index:
  total_tasks: N
  by_phase:
    P0: [parse-domain-brief, identify-gaps, elicit-clarifications, validate-understanding]
    P1: [classify-domain]
    P2: [design-structure, define-phases]
    P3: [define-agents]
    P4: [design-workflows]
    P5: [define-tasks]
    P6: [create-templates, create-checklists, create-knowledge]
    P7: [generate-all, generate-claude-md, generate-agents, ...]
    P8: [validate-system, validate-completeness, ...]

  by_agent:
    domain-analyst: [...]
    system-architect: [...]
    component-generator: [...]
    system-validator: [...]

  by_type:
    elicitation: [...]
    batch: [...]
    interactive: [...]

  by_checkpoint:
    GO_NO_GO: [...]
    REVIEW: [...]
    APPROVAL: [...]
```

---

## Success Criteria Checklist

- [ ] All workflow steps have corresponding tasks
- [ ] Each task has unique ID
- [ ] Each task assigned to agent
- [ ] Input/output chains complete (no gaps)
- [ ] Elicitation tasks identified
- [ ] Dependencies form valid DAG
- [ ] Parallel blocks identified
- [ ] Task index generated

---

## Error Handling

### Missing Workflow Steps
**Symptom:** Steps in workflow without tasks
**Cause:** Incomplete extraction
**Resolution:** Re-scan workflows, create missing tasks

### Orphan Tasks
**Symptom:** Tasks not connected to workflow
**Cause:** Task created but not linked
**Resolution:** Link to workflow or remove

### Circular Dependencies
**Symptom:** Dependency cycle detected
**Cause:** Invalid task ordering
**Resolution:** Review and break cycle

### Missing Agent Assignment
**Symptom:** Task without agent
**Cause:** Incomplete mapping
**Resolution:** Assign from agent-phase-map

---

## Notes

- **P1 Applied:** Parallel blocks identified from dependencies
- **P8 Applied:** Unique IDs for all tasks
- **P12 Applied:** Elicitation tasks clearly marked
- **DAG Validation:** Critical for correct execution order

---

## Related Tasks

- `design-workflows` - Prerequisite: provides workflow steps
- `define-agents` - Prerequisite: provides agent pool
- `create-templates` - Uses task specs for template content
- `generate-tasks` - Uses specs to generate task files
