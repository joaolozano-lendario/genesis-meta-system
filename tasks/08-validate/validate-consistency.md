---
task-id: validate-consistency
name: "Validate System Consistency"
purpose: "Check that all references and IDs are consistent across the system"
version: "1.0.0"
agent: system-validator

workflow-mode: batch
elicit: false
elicitation-type: minimal
user-confirmation-required: false

prerequisites:
  - "Generated system exists"
  - "Completeness validation passed"

inputs:
  - name: generated_system
    type: directory
    required: true
    description: "Directory containing generated system"
  - name: agents
    type: directory
    required: true
    description: "Generated agents"
  - name: tasks
    type: directory
    required: true
    description: "Generated tasks"
  - name: workflows
    type: directory
    required: true
    description: "Generated workflows"

outputs:
  - path: ".meta-sistema/validation/consistency_result.yaml"
    description: "Consistency validation results"
    format: yaml

validation:
  success-criteria:
    - "All agent references valid"
    - "All task references valid"
    - "All file references valid"
    - "All IDs unique"
    - "Score = 100%"

dependencies:
  tasks:
    - validate-system  # Invoked by
    - validate-completeness  # Should pass first
  templates: []
  checklists: []
  knowledge: []

human_checkpoint: false
checkpoint_type: null
---

# Validate System Consistency

## Purpose

Verify that all cross-references between components are valid. This includes agent references, task dependencies, workflow connections, and file paths.

## When to Use

**Use this task when:**
- Invoked by validate-system
- Completeness validation passed
- Checking internal consistency

**Do NOT use when:**
- Files are still being generated
- Checking content quality (use principles validator)

---

## The Process

```
┌─────────────────────────────────────────────────────────────────┐
│                    CONSISTENCY CHECK FLOW                       │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  [Build Reference Index]──►[Validate Each Category]            │
│                                                                 │
│  [Agent References]                                             │
│  [Task Dependencies]                                            │
│  [Workflow References]                                          │
│  [File Path References]                                         │
│  [ID Uniqueness]                                                │
│                                                                 │
│                          │                                      │
│                          ▼                                      │
│              [Calculate Score]──►[Report]                      │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## Step 1: Build Reference Index

Create index of all entities that can be referenced:

```yaml
reference_index:
  agents:
    # All agent IDs
    - id: "domain-analyst"
      file: "agents/domain-analyst.md"
    - id: "system-architect"
      file: "agents/system-architect.md"
    # Continue...

  tasks:
    # All task IDs
    - id: "interpret-domain-brief"
      file: "tasks/00-interpret/interpret-domain-brief.md"
    - id: "classify-domain"
      file: "tasks/01-classify/classify-domain.md"
    # Continue...

  workflows:
    # All workflow IDs
    - id: "main-workflow"
      file: "workflows/main-workflow.yaml"
    - id: "P0-workflow"
      file: "workflows/phase-workflows/P0.yaml"
    # Continue...

  templates:
    # All template IDs
    - id: "parsed-brief-template"
      file: "templates/parsed-brief-template.yaml"
    # Continue...

  checklists:
    # All checklist IDs
    - id: "g0-understanding"
      file: "checklists/gates/g0-understanding.md"
    # Continue...
```

---

## Step 2: Validate Agent References

Check that all @agent references point to valid agents:

```python
def validate_agent_references(files, agent_index):
    results = []

    for file in files:
        content = read(file)

        # Find @agent patterns
        agent_refs = find_pattern(content, r'@[\w-]+')

        for ref in agent_refs:
            agent_id = ref[1:]  # Remove @
            valid = agent_id in agent_index

            results.append({
                'file': file,
                'reference': ref,
                'valid': valid,
                'type': 'agent'
            })

    return results
```

### Agent Reference Patterns
```yaml
patterns:
  # Direct agent activation
  - pattern: "@{agent-id}"
    context: "Agent activation"

  # Agent in frontmatter
  - pattern: "agent: {agent-id}"
    context: "Task agent assignment"

  # Agent in handoffs
  - pattern: "to_agent: {agent-id}"
    context: "Workflow handoff"

  # Agent in delegation
  - pattern: "delegate_to: {agent-id}"
    context: "Agent boundary"
```

---

## Step 3: Validate Task Dependencies

Check that all task dependencies reference existing tasks:

```python
def validate_task_dependencies(task_files, task_index):
    results = []

    for file in task_files:
        content = yaml_load(file)
        frontmatter = content.frontmatter

        # Check task dependencies
        if 'dependencies' in frontmatter:
            for dep in frontmatter['dependencies'].get('tasks', []):
                valid = dep in task_index

                results.append({
                    'file': file,
                    'reference': dep,
                    'valid': valid,
                    'type': 'task_dependency'
                })

    return results
```

### Task Reference Patterns
```yaml
patterns:
  # Task dependencies
  - pattern: "tasks:\n  - {task-id}"
    context: "Task dependencies"

  # Prerequisite tasks
  - pattern: "prerequisites:\n  - {task-id} complete"
    context: "Task prerequisites"

  # Related tasks
  - pattern: "`{task-id}`"
    context: "Related tasks section"

  # Workflow task references
  - pattern: "task_id: {task-id}"
    context: "Workflow sub-phase"
```

---

## Step 4: Validate Workflow References

Check workflow connectivity:

```python
def validate_workflow_references(workflow_files, reference_index):
    results = []

    for file in workflow_files:
        content = yaml_load(file)

        # Check phase references
        for phase in content.get('phases', []):
            workflow_ref = phase.get('workflow_ref')
            if workflow_ref:
                valid = file_exists(workflow_ref)
                results.append({
                    'file': file,
                    'reference': workflow_ref,
                    'valid': valid,
                    'type': 'workflow_file'
                })

            # Check agent reference
            agent_ref = phase.get('primary_agent')
            if agent_ref:
                valid = agent_ref in reference_index['agents']
                results.append({
                    'file': file,
                    'reference': agent_ref,
                    'valid': valid,
                    'type': 'workflow_agent'
                })

        # Check gate references
        for gate in content.get('gates', []):
            on_pass = gate.get('on_pass')
            on_fail = gate.get('on_fail')

            for ref in [on_pass, on_fail]:
                if ref and ref not in ['ABORT', 'RESTART']:
                    valid = ref in [p.get('id') for p in content.get('phases', [])]
                    results.append({
                        'file': file,
                        'reference': ref,
                        'valid': valid,
                        'type': 'gate_target'
                    })

    return results
```

---

## Step 5: Validate File Path References

Check that all file path references are valid:

```python
def validate_file_references(files, system_dir):
    results = []

    for file in files:
        content = read(file)

        # Find file path patterns
        paths = find_pattern(content, r'[\w/-]+\.(yaml|yml|md|json)')

        for path in paths:
            # Skip examples and templates
            if '{{' in path or '{' in path:
                continue

            full_path = f"{system_dir}/{path}"
            valid = file_exists(full_path)

            results.append({
                'file': file,
                'reference': path,
                'valid': valid,
                'type': 'file_path'
            })

    return results
```

---

## Step 6: Validate ID Uniqueness

Ensure all IDs are unique within their category:

```python
def validate_id_uniqueness(reference_index):
    results = []

    for category, items in reference_index.items():
        ids = [item['id'] for item in items]
        seen = set()
        duplicates = []

        for id in ids:
            if id in seen:
                duplicates.append(id)
            seen.add(id)

        results.append({
            'category': category,
            'total': len(ids),
            'unique': len(seen),
            'duplicates': duplicates,
            'valid': len(duplicates) == 0
        })

    return results
```

---

## Step 7: Calculate Score

```python
def calculate_consistency_score(results):
    total_references = len(results.all_references)
    valid_references = sum(1 for r in results.all_references if r.valid)

    score = (valid_references / total_references) * 100
    return round(score, 2)
```

---

## Step 8: Generate Report

```yaml
# .meta-sistema/validation/consistency_result.yaml
consistency_result:
  metadata:
    validated_at: "{timestamp}"
    system: "{system_slug}"

  score:
    value: {N}
    threshold: 100
    status: PASS | FAIL

  summary:
    total_references: {N}
    valid_references: {N}
    invalid_references: {N}

  details:
    agent_references:
      total: {N}
      valid: {N}
      invalid: []

    task_dependencies:
      total: {N}
      valid: {N}
      invalid: []

    workflow_references:
      total: {N}
      valid: {N}
      invalid: []

    file_paths:
      total: {N}
      valid: {N}
      invalid: []

    id_uniqueness:
      agents:
        unique: true | false
        duplicates: []
      tasks:
        unique: true | false
        duplicates: []
      workflows:
        unique: true | false
        duplicates: []

  issues:
    - type: "invalid_reference"
      file: "{file}"
      reference: "{reference}"
      expected: "{what_should_exist}"

    # Continue for all issues...
```

---

## Success Criteria Checklist

- [ ] All @agent references valid
- [ ] All task dependencies valid
- [ ] All workflow references valid
- [ ] All file paths valid
- [ ] All IDs unique
- [ ] Score = 100%

---

## Error Handling

### Invalid Agent Reference
**Symptom:** @agent not found
**Cause:** Agent not generated or typo
**Resolution:** Fix reference or generate agent

### Broken Task Dependency
**Symptom:** Task depends on non-existent task
**Cause:** Task not generated or ID changed
**Resolution:** Update dependency or generate task

### Circular Dependency
**Symptom:** Task A depends on B, B depends on A
**Cause:** Invalid dependency chain
**Resolution:** Break cycle, reorder dependencies

### Duplicate IDs
**Symptom:** Same ID used multiple times
**Cause:** Generation error
**Resolution:** Make IDs unique, regenerate

---

## Notes

- **Strict Threshold:** 100% required - no broken references allowed
- **P8 Applied:** Unique ID validation
- **Critical:** Broken references cause runtime failures

---

## Related Tasks

- `validate-system` - Parent: orchestrates validation
- `validate-completeness` - Related: checks file existence
- `validate-principles` - Related: checks principles
