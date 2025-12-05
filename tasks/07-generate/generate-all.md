---
task-id: generate-all
name: "Generate Complete System"
purpose: "Orchestrate generation of all system components"
version: "1.0.0"
agent: component-generator

workflow-mode: interactive
elicit: true
elicitation-type: minimal
user-confirmation-required: true

prerequisites:
  - "Phase 6 Support complete (G6 passed)"
  - "All specs and support files exist"
  - "Output directory ready"

inputs:
  - name: architecture
    type: file
    required: true
    description: "System architecture specification"
  - name: agents
    type: file
    required: true
    description: "Agent specifications"
  - name: workflows
    type: file
    required: true
    description: "Workflow specifications"
  - name: tasks_spec
    type: file
    required: true
    description: "Task specifications"
  - name: templates
    type: directory
    required: true
    description: "Generated templates"
  - name: checklists
    type: directory
    required: true
    description: "Generated checklists"
  - name: knowledge
    type: directory
    required: true
    description: "Generated knowledge base"

outputs:
  - path: "outputs/systems/{slug}/"
    description: "Complete generated system"
    format: directory
  - path: "outputs/systems/{slug}/generation-manifest.yaml"
    description: "Manifest of all generated files"
    format: yaml

validation:
  success-criteria:
    - "All components generated"
    - "Directory structure correct"
    - "No placeholder values"
    - "All references valid"
    - "User approved before generation (G7)"

dependencies:
  tasks:
    - create-templates
    - create-checklists
    - create-knowledge
  templates:
    - All templates from Phase 6
  checklists:
    - checklists/gates/g7-assembly.md
  knowledge:
    - All knowledge from Phase 6

human_checkpoint: true
checkpoint_type: GO_NO_GO

checkpoints:
  - id: g7-pre-generation
    type: GO_NO_GO
    after_step: 1
    blocking: true
    message: "Confirm generation specs before creating files"
---

# Generate Complete System

## Purpose

Orchestrate the generation of all system components by invoking sub-tasks in the correct order. This is the master generation task that produces the complete Claude Code Native system.

## When to Use

**Use this task when:**
- All phases 0-6 are complete
- All specs and support files ready
- Ready to generate the actual system

**Do NOT use when:**
- Missing specifications
- Support files incomplete
- Need to regenerate single component (use specific generate task)

---

## The Process

```
┌─────────────────────────────────────────────────────────────────┐
│                    GENERATE ALL FLOW                            │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  [Validate Inputs]──►[G7: PRE-GENERATION]                      │
│                              │                                  │
│                              ▼                                  │
│  [Create Directory Structure]                                   │
│                              │                                  │
│                              ▼                                  │
│  ┌───────────────────────────────────────────────────┐         │
│  │           PARALLEL GENERATION BLOCK               │         │
│  │                                                   │         │
│  │  [generate-claude-md]   [generate-config]        │         │
│  │  [generate-settings]                              │         │
│  │                                                   │         │
│  │  [generate-agents]  [generate-workflows]         │         │
│  │  [generate-tasks]                                 │         │
│  └───────────────────────────────────────────────────┘         │
│                              │                                  │
│                              ▼                                  │
│  [Copy Support Files]                                           │
│                              │                                  │
│                              ▼                                  │
│  [Generate Manifest]──►[Proceed to Validation]                 │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## Step 1: Validate Pre-Generation

Before generating, validate all inputs are ready:

```yaml
pre_generation_check:
  specifications:
    - file: architecture.yaml
      status: exists | missing
    - file: agents.yaml
      status: exists | missing
    - file: workflows/main-workflow.yaml
      status: exists | missing
    - file: tasks_spec.yaml
      status: exists | missing

  support_files:
    - directory: templates/
      files_count: N
      status: complete | incomplete
    - directory: checklists/
      files_count: N
      status: complete | incomplete
    - directory: knowledge/
      files_count: N
      status: complete | incomplete

  validation_result:
    ready: true | false
    missing: []
    warnings: []
```

**Use AskUserQuestion for G7 checkpoint:**

```yaml
questions:
  - question: "Ready to generate the system?"
    header: "Generate"
    multiSelect: false
    options:
      - label: "Yes"
        description: "All specs validated, proceed with generation"
      - label: "Review"
        description: "Show me what will be generated first"
      - label: "Wait"
        description: "Not ready yet, need to check something"
```

---

## Step 2: Create Directory Structure

Create the output directory structure:

```
outputs/systems/{slug}/
├── .claude/
│   ├── commands/
│   │   └── {SystemName}/
│   │       ├── tasks/
│   │       └── agents/
│   ├── skills/
│   └── settings.local.json
├── agents/
├── tasks/
│   └── {phase}/
├── workflows/
├── templates/
├── checklists/
├── knowledge/
├── hooks/
├── ops/
│   └── sops/
├── config.yaml
├── CLAUDE.md
└── README.md
```

```bash
# Directory creation
mkdir -p outputs/systems/{slug}/.claude/commands/{SystemName}/tasks
mkdir -p outputs/systems/{slug}/.claude/commands/{SystemName}/agents
mkdir -p outputs/systems/{slug}/.claude/skills
mkdir -p outputs/systems/{slug}/agents
mkdir -p outputs/systems/{slug}/tasks
mkdir -p outputs/systems/{slug}/workflows
mkdir -p outputs/systems/{slug}/templates
mkdir -p outputs/systems/{slug}/checklists
mkdir -p outputs/systems/{slug}/knowledge
mkdir -p outputs/systems/{slug}/hooks
mkdir -p outputs/systems/{slug}/ops/sops
```

---

## Step 3: Invoke Generation Sub-Tasks

Use Task tool to invoke generation sub-tasks in parallel where possible:

### Parallel Block 1: Core Files
```yaml
# These have no dependencies on each other
parallel_tasks:
  - task: generate-claude-md
    agent: component-generator
    priority: high

  - task: generate-config
    agent: component-generator
    priority: high

  - task: generate-settings
    agent: component-generator
    priority: high
```

### Parallel Block 2: Components
```yaml
# These can run in parallel after core files
parallel_tasks:
  - task: generate-agents
    agent: component-generator
    priority: high

  - task: generate-workflows
    agent: component-generator
    priority: medium

  - task: generate-tasks
    agent: component-generator
    priority: high
```

### Task Tool Pattern
```python
# Using Task tool for parallel generation
# Reference: knowledge/task-tool-patterns.yaml

def generate_parallel(tasks):
    """Invoke multiple generation tasks in parallel using Task tool."""

    # Block 1: Core files (in parallel)
    invoke_parallel([
        Task("generate-claude-md", agent="component-generator"),
        Task("generate-config", agent="component-generator"),
        Task("generate-settings", agent="component-generator")
    ])

    # Block 2: Components (in parallel, after Block 1)
    invoke_parallel([
        Task("generate-agents", agent="component-generator"),
        Task("generate-workflows", agent="component-generator"),
        Task("generate-tasks", agent="component-generator")
    ])
```

---

## Step 4: Copy Support Files

Copy generated support files to output:

```yaml
copy_operations:
  templates:
    from: .meta-sistema/support/templates/
    to: outputs/systems/{slug}/templates/

  checklists:
    from: .meta-sistema/support/checklists/
    to: outputs/systems/{slug}/checklists/

  knowledge:
    from: .meta-sistema/support/knowledge/
    to: outputs/systems/{slug}/knowledge/
```

---

## Step 5: Generate Manifest

Create manifest of all generated files:

```yaml
# outputs/systems/{slug}/generation-manifest.yaml
generation_manifest:
  system:
    name: "{system_name}"
    slug: "{slug}"
    domain_type: "{type}"
    generated_at: "{timestamp}"
    genesis_version: "1.0.0"

  statistics:
    total_files: N
    agents: X
    tasks: Y
    workflows: Z
    templates: A
    checklists: B
    knowledge: C

  files:
    core:
      - path: CLAUDE.md
        size: {bytes}
        checksum: {sha256}

      - path: config.yaml
        size: {bytes}
        checksum: {sha256}

      - path: .claude/settings.local.json
        size: {bytes}
        checksum: {sha256}

    agents:
      - path: agents/{agent-id}.md
        size: {bytes}
        checksum: {sha256}
      # Continue for all agents...

    tasks:
      - path: tasks/{phase}/{task-id}.md
        size: {bytes}
        checksum: {sha256}
      # Continue for all tasks...

    workflows:
      - path: workflows/main-workflow.yaml
        size: {bytes}
        checksum: {sha256}
      # Continue for all workflows...

    # Continue for all categories...

  validation:
    all_files_generated: true | false
    no_placeholders: true | false
    valid_references: true | false
    ready_for_validation: true | false
```

---

## Step 6: Prepare for Validation

After generation, prepare validation handoff:

```yaml
validation_handoff:
  from_task: generate-all
  to_task: validate-system

  outputs_to_validate:
    - outputs/systems/{slug}/

  manifest: generation-manifest.yaml

  notes:
    - "All files generated"
    - "Ready for Phase 8 validation"
```

---

## Success Criteria Checklist

- [ ] All inputs validated before generation
- [ ] User approved generation (G7)
- [ ] Directory structure created
- [ ] CLAUDE.md generated
- [ ] config.yaml generated
- [ ] settings.local.json generated
- [ ] All agents generated
- [ ] All tasks generated
- [ ] All workflows generated
- [ ] Support files copied
- [ ] Generation manifest created
- [ ] No placeholder values remain
- [ ] All references valid

---

## Error Handling

### Missing Specification
**Symptom:** Required spec file not found
**Cause:** Previous phase incomplete
**Resolution:** Complete previous phase, retry

### Generation Failure
**Symptom:** Sub-task fails to generate
**Cause:** Template error or invalid spec
**Resolution:** Log error, retry sub-task

### Directory Permission
**Symptom:** Cannot create output directory
**Cause:** Permission issue
**Resolution:** Check permissions, use alternative path

### Incomplete Generation
**Symptom:** Some files not generated
**Cause:** Sub-task error
**Resolution:** Check manifest, regenerate missing files

---

## Notes

- **P1 Applied:** Parallel generation blocks
- **P2 Applied:** Manifest for state tracking
- **P7 Applied:** Complete system generation
- **Idempotent:** Can be re-run safely

---

## Related Tasks

- `create-templates` - Prerequisite: provides templates
- `create-checklists` - Prerequisite: provides checklists
- `create-knowledge` - Prerequisite: provides knowledge
- `generate-claude-md` - Sub-task: generates CLAUDE.md
- `generate-agents` - Sub-task: generates agents
- `generate-tasks` - Sub-task: generates tasks
- `generate-workflows` - Sub-task: generates workflows
- `generate-config` - Sub-task: generates config.yaml
- `generate-settings` - Sub-task: generates settings
- `validate-system` - Next: validates generated system
