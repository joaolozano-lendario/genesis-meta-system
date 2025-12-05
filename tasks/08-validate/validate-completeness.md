---
task-id: validate-completeness
name: "Validate System Completeness"
purpose: "Check that all required files and components exist"
version: "1.0.0"
agent: system-validator

workflow-mode: batch
elicit: false
elicitation-type: minimal
user-confirmation-required: false

prerequisites:
  - "Generation manifest exists"
  - "Generated system directory exists"

inputs:
  - name: generation_manifest
    type: file
    required: true
    description: "Manifest listing all generated files"
  - name: generated_system
    type: directory
    required: true
    description: "Directory containing generated system"
  - name: architecture
    type: file
    required: true
    description: "Architecture spec for expected components"

outputs:
  - path: ".meta-sistema/validation/completeness_result.yaml"
    description: "Completeness validation results"
    format: yaml

validation:
  success-criteria:
    - "All manifest files exist"
    - "No empty files"
    - "Required sections present"
    - "Score >= 95%"

dependencies:
  tasks:
    - validate-system  # Invoked by
  templates: []
  checklists:
    - checklists/completeness-checklist.md
  knowledge: []

human_checkpoint: false
checkpoint_type: null
---

# Validate System Completeness

## Purpose

Verify that all expected files and components exist in the generated system. This is the first validation check and ensures nothing is missing.

## When to Use

**Use this task when:**
- Invoked by validate-system
- Generation is complete
- Checking file existence

**Do NOT use when:**
- Generation still in progress
- Checking content quality (use other validators)

---

## The Process

```
┌─────────────────────────────────────────────────────────────────┐
│                    COMPLETENESS CHECK FLOW                      │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  [Load Manifest]──►[Check Each File]──►[Record Results]        │
│                                                                 │
│  [Check Core Files]                                             │
│  [Check Agents]                                                 │
│  [Check Tasks]                                                  │
│  [Check Workflows]                                              │
│  [Check Support Files]                                          │
│                                                                 │
│                          │                                      │
│                          ▼                                      │
│              [Calculate Score]──►[Report]                      │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## Step 1: Load Expected Files

From manifest and architecture, build list of expected files:

```yaml
expected_files:
  core:
    required:
      - path: "CLAUDE.md"
        type: "file"
        min_size: 1000  # bytes

      - path: "config.yaml"
        type: "file"
        min_size: 500

      - path: ".claude/settings.local.json"
        type: "file"
        min_size: 100

      - path: "README.md"
        type: "file"
        min_size: 200

  agents:
    directory: "agents/"
    expected_count: {N}  # From architecture
    pattern: "*.md"

  tasks:
    directory: "tasks/"
    expected_count: {N}  # From architecture
    subdirectories: true
    pattern: "**/*.md"

  workflows:
    directory: "workflows/"
    required:
      - "main-workflow.yaml"
      - "workflow-index.yaml"
    subdirectory: "phase-workflows/"
    expected_count: {N}  # Number of phases

  support:
    templates:
      directory: "templates/"
      expected_count: {N}

    checklists:
      directory: "checklists/"
      expected_count: {N}

    knowledge:
      directory: "knowledge/"
      expected_count: {N}
```

---

## Step 2: Check Each Category

### Core Files Check
```python
def check_core_files(expected, system_dir):
    results = []

    for file in expected.core.required:
        path = f"{system_dir}/{file.path}"
        exists = file_exists(path)
        size = file_size(path) if exists else 0
        valid = exists and size >= file.min_size

        results.append({
            'file': file.path,
            'exists': exists,
            'size': size,
            'min_size': file.min_size,
            'valid': valid
        })

    return results
```

### Agents Check
```python
def check_agents(expected, system_dir):
    agent_dir = f"{system_dir}/{expected.agents.directory}"
    files = glob(f"{agent_dir}/{expected.agents.pattern}")

    return {
        'expected_count': expected.agents.expected_count,
        'actual_count': len(files),
        'files': files,
        'missing': expected.agents.expected_count - len(files),
        'valid': len(files) >= expected.agents.expected_count
    }
```

### Tasks Check
```python
def check_tasks(expected, system_dir):
    task_dir = f"{system_dir}/{expected.tasks.directory}"
    files = glob(f"{task_dir}/{expected.tasks.pattern}")

    return {
        'expected_count': expected.tasks.expected_count,
        'actual_count': len(files),
        'files': files,
        'missing': expected.tasks.expected_count - len(files),
        'valid': len(files) >= expected.tasks.expected_count
    }
```

### Workflows Check
```python
def check_workflows(expected, system_dir):
    workflow_dir = f"{system_dir}/{expected.workflows.directory}"

    required_check = all(
        file_exists(f"{workflow_dir}/{f}")
        for f in expected.workflows.required
    )

    phase_workflows = glob(f"{workflow_dir}/{expected.workflows.subdirectory}/*.yaml")

    return {
        'required_present': required_check,
        'phase_workflows_expected': expected.workflows.expected_count,
        'phase_workflows_actual': len(phase_workflows),
        'valid': required_check and len(phase_workflows) >= expected.workflows.expected_count
    }
```

### Support Files Check
```python
def check_support(expected, system_dir):
    results = {}

    for category in ['templates', 'checklists', 'knowledge']:
        dir_path = f"{system_dir}/{expected.support[category].directory}"
        files = glob(f"{dir_path}/**/*")
        expected_count = expected.support[category].expected_count

        results[category] = {
            'expected': expected_count,
            'actual': len(files),
            'valid': len(files) >= expected_count
        }

    return results
```

---

## Step 3: Check File Content

For each file, perform basic content validation:

```yaml
content_checks:
  # No empty files
  - check: "file_size > 0"
    message: "File is empty"

  # No placeholder values
  - check: "{{...}} not in content"
    message: "Contains placeholder values"

  # Valid format
  - check: "parseable"
    message: "Invalid YAML/MD/JSON format"

  # Required sections (for markdown)
  - check: "has_frontmatter"
    message: "Missing YAML frontmatter"
```

---

## Step 4: Calculate Score

```python
def calculate_completeness_score(results):
    total_expected = 0
    total_present = 0

    # Core files
    total_expected += len(results.core)
    total_present += sum(1 for r in results.core if r.valid)

    # Agents
    total_expected += results.agents.expected_count
    total_present += results.agents.actual_count

    # Tasks
    total_expected += results.tasks.expected_count
    total_present += results.tasks.actual_count

    # Workflows
    total_expected += results.workflows.phase_workflows_expected + 2  # +2 for required
    total_present += results.workflows.phase_workflows_actual
    if results.workflows.required_present:
        total_present += 2

    # Support files
    for category in ['templates', 'checklists', 'knowledge']:
        total_expected += results.support[category].expected
        total_present += min(results.support[category].actual,
                            results.support[category].expected)

    score = (total_present / total_expected) * 100
    return round(score, 2)
```

---

## Step 5: Generate Report

```yaml
# .meta-sistema/validation/completeness_result.yaml
completeness_result:
  metadata:
    validated_at: "{timestamp}"
    system: "{system_slug}"

  score:
    value: {N}
    threshold: 95
    status: PASS | FAIL

  summary:
    total_expected: {N}
    total_present: {N}
    missing_count: {N}

  details:
    core_files:
      - file: "CLAUDE.md"
        status: PRESENT | MISSING | EMPTY
        size: {N}

      - file: "config.yaml"
        status: PRESENT | MISSING | EMPTY
        size: {N}
      # Continue...

    agents:
      expected: {N}
      present: {N}
      missing: []

    tasks:
      expected: {N}
      present: {N}
      missing: []

    workflows:
      main_workflow: PRESENT | MISSING
      phase_workflows:
        expected: {N}
        present: {N}
      missing: []

    support:
      templates:
        expected: {N}
        present: {N}
      checklists:
        expected: {N}
        present: {N}
      knowledge:
        expected: {N}
        present: {N}

  issues:
    critical: []
    warning: []
    info: []
```

---

## Success Criteria Checklist

- [ ] All core files exist and non-empty
- [ ] Expected number of agents present
- [ ] Expected number of tasks present
- [ ] All required workflows exist
- [ ] Support files present
- [ ] No empty files
- [ ] Score >= 95%

---

## Error Handling

### Missing Directory
**Symptom:** Expected directory doesn't exist
**Cause:** Generation didn't create directory
**Resolution:** Flag as critical, directory must exist

### Empty Files
**Symptom:** Files exist but are empty
**Cause:** Generation error
**Resolution:** Flag for regeneration

### Missing Core File
**Symptom:** CLAUDE.md or config.yaml missing
**Cause:** Critical generation failure
**Resolution:** Cannot proceed, must regenerate

---

## Notes

- **Parallel Safe:** Can run in parallel with other validators
- **Non-Blocking:** Reports issues but doesn't block
- **Threshold:** 95% allows for minor omissions

---

## Related Tasks

- `validate-system` - Parent: orchestrates validation
- `validate-consistency` - Related: checks references
- `validate-principles` - Related: checks principles
