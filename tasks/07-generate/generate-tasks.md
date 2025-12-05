---
task-id: generate-tasks
name: "Generate Task Files"
purpose: "Generate all task definition files for the target system"
version: "1.0.0"
agent: component-generator

workflow-mode: batch
elicit: false
elicitation-type: minimal
user-confirmation-required: false

prerequisites:
  - "Task specifications complete"
  - "Output directory exists"
  - "Templates available"

inputs:
  - name: tasks_spec
    type: file
    required: true
    description: "Task specifications from Phase 5"
  - name: agents
    type: file
    required: true
    description: "Agent specifications for assignment"
  - name: templates_index
    type: file
    required: true
    description: "Index of available templates"

outputs:
  - path: "outputs/systems/{slug}/tasks/"
    description: "Directory with task files organized by phase"
    format: md
  - path: "outputs/systems/{slug}/.claude/commands/{SystemName}/tasks/"
    description: "Slash command tasks"
    format: md

validation:
  success-criteria:
    - "All tasks generated"
    - "Organized by phase"
    - "No placeholder values"
    - "Agent assignments correct"

dependencies:
  tasks:
    - generate-all  # Invoked by
    - define-tasks
  templates:
    - templates/system-output/task-template.md
  checklists: []
  knowledge:
    - knowledge/task-patterns.yaml
    - knowledge/elicitation-patterns.yaml

human_checkpoint: false
checkpoint_type: null
---

# Generate Task Files

## Purpose

Generate all task definition files from the task specifications. Each task gets a complete instruction file with steps, inputs, outputs, and validation criteria.

## When to Use

**Use this task when:**
- Invoked by generate-all
- Task specifications are complete
- Output directory exists

**Do NOT use when:**
- Tasks not yet defined
- Modifying single task (use edit directly)

---

## The Process

```
┌─────────────────────────────────────────────────────────────────┐
│                    GENERATE TASKS FLOW                          │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  [Load tasks_spec.yaml]──►[Group by Phase]                     │
│                               │                                 │
│                               ▼                                 │
│                    [For Each Phase]                             │
│                               │                                 │
│                               ▼                                 │
│                    [For Each Task]──►[Apply Template]          │
│                                           │                     │
│                                           ▼                     │
│                                    [Write Task File]           │
│                                           │                     │
│                                           ▼                     │
│                        [Create Slash Command if needed]        │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## Task File Structure

Generate each task with this structure:

```markdown
---
task-id: {task-id}
name: "{Task Name}"
purpose: "{Task purpose}"
version: "1.0.0"
agent: {agent-id}

workflow-mode: {interactive | batch}
elicit: {true | false}
elicitation-type: {guided | minimal}
user-confirmation-required: {true | false}

prerequisites:
  - "{Prerequisite 1}"
  - "{Prerequisite 2}"

inputs:
  - name: {input_name}
    type: {file | inline}
    required: {true | false}
    description: "{Input description}"

outputs:
  - path: "{output_path}"
    description: "{Output description}"
    format: {yaml | md | json}

validation:
  success-criteria:
    - "{Criterion 1}"
    - "{Criterion 2}"

dependencies:
  tasks:
    - {prerequisite-task-1}
  templates:
    - {template-1}
  checklists:
    - {checklist-1}
  knowledge:
    - {knowledge-file-1}

human_checkpoint: {true | false}
checkpoint_type: {GO_NO_GO | REVIEW | APPROVAL | null}
---

# {Task Name}

## Purpose

{Detailed description of what this task does and why it matters.}

## When to Use

**Use this task when:**
- {Use case 1}
- {Use case 2}

**Do NOT use when:**
- {Non-use case 1}
- {Non-use case 2}

---

## Instructions

### Step 1: {Step Name}

{Detailed instructions for step 1}

**Output:**
```{format}
{Output template}
```

### Step 2: {Step Name}

{Detailed instructions for step 2}

{Continue for all steps...}

---

{If elicit: true}
## HUMAN CHECKPOINT: {Checkpoint Name}

{Checkpoint instructions with AskUserQuestion pattern}

---

## Validation

Before completing, verify:

- [ ] {Validation item 1}
- [ ] {Validation item 2}
- [ ] {Validation item 3}

---

## Error Handling

### {Error Type 1}
**Symptom:** {What you'll see}
**Cause:** {Why it happens}
**Resolution:** {How to fix}

---

## Next Steps

After completing this task:
1. {Next step 1}
2. {Next step 2}

---

*Task generated by GENESIS*
```

---

## Directory Organization

Organize tasks by phase:

```
tasks/
├── 00-interpret/
│   ├── interpret-domain-brief.md
│   └── validate-understanding.md
├── 01-classify/
│   └── classify-domain.md
├── 02-structure/
│   ├── design-structure.md
│   └── define-phases.md
├── 03-agents/
│   └── define-agents.md
├── 04-workflows/
│   └── design-workflows.md
├── 05-tasks/
│   └── define-tasks.md
├── 06-support/
│   ├── create-templates.md
│   ├── create-checklists.md
│   └── create-knowledge.md
├── 07-generate/
│   ├── generate-all.md
│   ├── generate-claude-md.md
│   └── ...
└── 08-validate/
    ├── validate-system.md
    └── ...
```

---

## Generation Process

### Step 1: Load Task Specifications
```python
def load_tasks(tasks_spec_file):
    spec = yaml.load(tasks_spec_file)
    return group_by_phase(spec.tasks)
```

### Step 2: Generate Phase Directories
```python
def create_phase_dirs(phases, output_dir):
    for phase in phases:
        phase_dir = f"{output_dir}/tasks/{phase.id}-{phase.name}"
        mkdir(phase_dir)
```

### Step 3: Generate Each Task
```python
def generate_task(task_spec, template, agents):
    agent = find_agent(task_spec.agent, agents)

    content = template.render({
        'TASK_ID': task_spec.id,
        'TASK_NAME': task_spec.name,
        'PURPOSE': task_spec.purpose,
        'AGENT_ID': agent.id,
        'WORKFLOW_MODE': task_spec.mode.workflow,
        'ELICIT': task_spec.mode.elicit,
        'INPUTS': task_spec.inputs,
        'OUTPUTS': task_spec.outputs,
        'STEPS': generate_steps(task_spec),
        'VALIDATION': task_spec.success_criteria,
        'CHECKPOINT': task_spec.checkpoint
    })

    return content
```

### Step 4: Write Task Files
```python
def write_task_files(tasks_by_phase, output_dir):
    for phase, tasks in tasks_by_phase.items():
        phase_dir = f"{output_dir}/tasks/{phase}/"

        for task in tasks:
            task_path = f"{phase_dir}/{task.id}.md"
            write(task_path, generate_task(task, template, agents))

            # Slash command for primary tasks
            if task.is_primary:
                cmd_path = f"{output_dir}/.claude/commands/{SystemName}/tasks/{task.id}.md"
                write(cmd_path, generate_slash_task(task))
```

---

## Slash Command Task Format

For tasks that should be invokable via slash command:

```markdown
---
description: "{Task purpose} - {brief description}"
---

# /{system-slug}:tasks:{task-id}

{Include full task content}

---

## Quick Invocation

```
/{system-slug}:tasks:{task-id}
```

## Parameters

{List any parameters the command accepts}

---

*Invoke to execute this task*
```

---

## Elicitation Task Handling

For tasks with `elicit: true`, include AskUserQuestion patterns:

```markdown
## HUMAN CHECKPOINT: {Checkpoint Name}

Present the following to the user:

{Summary of what was done}

**Use AskUserQuestion tool:**

```yaml
questions:
  - question: "{Question text}"
    header: "{Short header}"
    multiSelect: false
    options:
      - label: "{Option 1}"
        description: "{Consequence of choosing}"
      - label: "{Option 2}"
        description: "{Consequence of choosing}"
```

**On response:**
- **{Option 1}:** {What happens}
- **{Option 2}:** {What happens}
```

---

## Parallel Generation

Multiple tasks can be generated in parallel within each phase:

```yaml
# Parallel task generation within phase
parallel_generation:
  phase_0:
    tasks:
      - generate_task(interpret-domain-brief)
      - generate_task(validate-understanding)
    synchronize: true

  phase_6:
    tasks:
      - generate_task(create-templates)
      - generate_task(create-checklists)
      - generate_task(create-knowledge)
    synchronize: true
```

---

## Success Criteria Checklist

- [ ] All tasks from tasks_spec.yaml generated
- [ ] Tasks organized by phase directory
- [ ] Each task has complete instructions
- [ ] No placeholder values in any file
- [ ] Agent assignments are valid
- [ ] Elicitation patterns included where needed
- [ ] Slash commands created for primary tasks
- [ ] Dependencies reference valid tasks

---

## Error Handling

### Missing Template
**Symptom:** Task template not found
**Cause:** templates/system-output/ incomplete
**Resolution:** Use inline template as fallback

### Invalid Agent Reference
**Symptom:** Task references non-existent agent
**Cause:** Agent removed or ID changed
**Resolution:** Update agent reference, regenerate

### Circular Dependency
**Symptom:** Task depends on itself
**Cause:** Invalid dependency specification
**Resolution:** Fix dependency chain, regenerate

---

## Notes

- **Parallel Safe:** Can run in parallel with generate-agents, generate-workflows
- **Phase Organization:** Critical for navigability
- **Elicitation Patterns:** Must follow knowledge/elicitation-patterns.yaml

---

## Related Tasks

- `generate-all` - Parent: invokes this task
- `define-tasks` - Prerequisite: provides specifications
- `generate-agents` - Parallel: can run together
- `generate-workflows` - Parallel: can run together
