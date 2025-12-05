---
task-id: validate-system
name: Validate Generated System (Automated Scoring)
agent: system-validator
version: 2.0.0
purpose: Validate quality with REAL automated scoring using Glob, Grep, and Read tools

workflow-mode: interactive
elicit: false

state-of-art-features:
  - Glob for file counting (real numbers)
  - Grep for reference validation (real checks)
  - Automated score calculation (not estimates)
  - TodoWrite for progress tracking
  - Machine-readable output

prerequisites:
  - Generated system exists at specified path

inputs:
  - name: system_path
    type: string
    required: true
    description: "Path to the generated system to validate"
  - name: validation_level
    type: enum
    required: false
    options: ["quick", "standard", "comprehensive"]
    default: "standard"

outputs:
  - path: "{system_path}/validation-report.md"
    description: Detailed validation report with real scores
  - path: "{system_path}/validation-summary.yaml"
    description: Machine-readable validation results

validation:
  success-criteria:
    - "Completeness >= 80%"
    - "Consistency = 100%"
    - "Principles >= 80%"

user-confirmation-required: false
---

# Validate Generated System (State-of-Art v2.0 - Automated Scoring)

## CRITICAL: This Task Uses REAL Automated Scoring

Unlike v1.0 which estimated scores, this version:
- **COUNTS files** using Glob tool
- **VERIFIES references** using Grep tool
- **CALCULATES scores** using actual numbers
- **NO estimates** - all scores are computed

---

## Step 1: Initialize Validation

**Use TodoWrite** to track progress:

```yaml
TodoWrite:
  todos:
    - content: "Read system config and determine expected components"
      status: "in_progress"
      activeForm: "Reading system config"
    - content: "Count actual files (Completeness)"
      status: "pending"
      activeForm: "Counting files"
    - content: "Verify references (Consistency)"
      status: "pending"
      activeForm: "Verifying references"
    - content: "Check principles (P1-P20)"
      status: "pending"
      activeForm: "Checking principles"
    - content: "Calculate final scores"
      status: "pending"
      activeForm: "Calculating scores"
    - content: "Generate validation report"
      status: "pending"
      activeForm: "Generating report"
```

---

## Step 2: Read System Configuration

**Action:** Read the system's config to understand expected components

```yaml
read_files:
  - "{system_path}/config.yaml"  # Get expected counts
  - "{system_path}/CLAUDE.md"    # Get system structure
```

**Extract expectations:**

```yaml
expected:
  agents: "[Number from config or CLAUDE.md]"
  tasks: "[Number from config or CLAUDE.md]"
  workflows: "[Number from config or CLAUDE.md]"
  templates: "[Number from config, 0 if not specified]"
  checklists: "[Number from config, 0 if not specified]"
  knowledge: "[Number from config, 0 if not specified]"

required_files:
  - CLAUDE.md
  - config.yaml
  - README.md
  - STATE.yaml
```

**Mark todo complete, next in_progress**

---

## Step 3: COMPLETENESS - Count Actual Files (AUTOMATED)

### 3.1 Count Agents

**USE Glob tool:**

```yaml
Glob:
  pattern: "agents/*.md"
  path: "{system_path}"
```

**Record:** `actual_agents = [count of results]`

### 3.2 Count Tasks

**USE Glob tool:**

```yaml
Glob:
  pattern: "tasks/**/*.md"
  path: "{system_path}"
```

**Record:** `actual_tasks = [count of results]`

### 3.3 Count Workflows

**USE Glob tool:**

```yaml
Glob:
  pattern: "workflows/*.yaml"
  path: "{system_path}"
```

**Record:** `actual_workflows = [count of results]`

### 3.4 Count Templates

**USE Glob tool:**

```yaml
Glob:
  pattern: "templates/*.md"
  path: "{system_path}"
```

**Record:** `actual_templates = [count of results]`

### 3.5 Count Checklists

**USE Glob tool:**

```yaml
Glob:
  pattern: "checklists/*.md"
  path: "{system_path}"
```

**Record:** `actual_checklists = [count of results]`

### 3.6 Count Knowledge Files

**USE Glob tool:**

```yaml
Glob:
  pattern: "knowledge/*.yaml"
  path: "{system_path}"
```

**Record:** `actual_knowledge = [count of results]`

### 3.7 Check Required Files

**USE Glob for each:**

```yaml
required_files_check:
  - file: "CLAUDE.md"
    exists: "[true/false from Glob]"
  - file: "config.yaml"
    exists: "[true/false from Glob]"
  - file: "README.md"
    exists: "[true/false from Glob]"
  - file: "STATE.yaml"
    exists: "[true/false from Glob]"
```

### 3.8 Calculate Completeness Score

**Formula:**

```python
# Component completeness
if expected_agents > 0:
    agents_score = min(actual_agents / expected_agents, 1.0)
else:
    agents_score = 1.0 if actual_agents >= 1 else 0.0

# Same for tasks, workflows, etc.
tasks_score = min(actual_tasks / expected_tasks, 1.0) if expected_tasks > 0 else (1.0 if actual_tasks >= 1 else 0.0)
workflows_score = min(actual_workflows / expected_workflows, 1.0) if expected_workflows > 0 else (1.0 if actual_workflows >= 1 else 0.0)

# Required files (all must exist)
required_files_score = (files_found / 4)  # 4 required files

# Component scores (average of what's expected)
components = [s for s in [agents_score, tasks_score, workflows_score] if expected > 0]
component_score = sum(components) / len(components) if components else 1.0

# Final completeness
COMPLETENESS = (component_score * 0.7) + (required_files_score * 0.3)
COMPLETENESS_PERCENT = round(COMPLETENESS * 100)
```

**Record results:**

```yaml
completeness:
  agents:
    expected: X
    actual: Y
    score: "Y/X or 100% if X=0 and Y>=1"
  tasks:
    expected: X
    actual: Y
    score: "Y/X"
  workflows:
    expected: X
    actual: Y
    score: "Y/X"
  required_files:
    found: N
    total: 4
    score: "N/4"

  FINAL_COMPLETENESS: "[CALCULATED]%"
```

**Mark todo complete, next in_progress**

---

## Step 4: CONSISTENCY - Verify References (AUTOMATED)

### 4.1 Find All Agent References

**USE Grep tool:**

```yaml
Grep:
  pattern: "@[a-z-]+"
  path: "{system_path}"
  glob: "**/*.md"
  output_mode: "content"
```

**Extract list of referenced agents**

### 4.2 Verify Agent References Exist

For each referenced agent:

```yaml
Glob:
  pattern: "agents/{agent-id}.md"
  path: "{system_path}"
```

**Record:**
- `total_agent_refs = [count]`
- `valid_agent_refs = [count that exist]`

### 4.3 Find All Task References

**USE Grep tool:**

```yaml
Grep:
  pattern: "tasks/[a-z0-9-]+\\.md"
  path: "{system_path}"
  glob: "workflows/*.yaml"
  output_mode: "content"
```

### 4.4 Verify Task References Exist

For each referenced task:

```yaml
Glob:
  pattern: "tasks/**/{task-id}.md"
  path: "{system_path}"
```

**Record:**
- `total_task_refs = [count]`
- `valid_task_refs = [count that exist]`

### 4.5 Find Template References

**USE Grep tool:**

```yaml
Grep:
  pattern: "templates/[a-z0-9-]+\\.(md|yaml)"
  path: "{system_path}"
  glob: "**/*.md"
  output_mode: "content"
```

### 4.6 Calculate Consistency Score

**Formula:**

```python
total_refs = total_agent_refs + total_task_refs + total_template_refs
valid_refs = valid_agent_refs + valid_task_refs + valid_template_refs

if total_refs > 0:
    CONSISTENCY = valid_refs / total_refs
else:
    CONSISTENCY = 1.0  # No refs = nothing to break

CONSISTENCY_PERCENT = round(CONSISTENCY * 100)
```

**Record results:**

```yaml
consistency:
  agent_references:
    total: X
    valid: Y
    broken: "[list of broken refs]"
  task_references:
    total: X
    valid: Y
    broken: "[list of broken refs]"
  template_references:
    total: X
    valid: Y
    broken: "[list of broken refs]"

  FINAL_CONSISTENCY: "[CALCULATED]%"
```

**Mark todo complete, next in_progress**

---

## Step 5: PRINCIPLES - Check P1-P20 (SEMI-AUTOMATED)

### 5.1 Automated Principle Checks

**P1: Parallelism-First**
```yaml
Grep:
  pattern: "(parallel|Task tool|block_1|simultaneously)"
  path: "{system_path}"
  glob: "**/*.md"
  output_mode: "count"
```
- PASS if count > 0

**P2: State-Externalized**
```yaml
Glob:
  pattern: "STATE.yaml"
  path: "{system_path}"
```
- PASS if exists

**P3: Knowledge-as-Files**
```yaml
Glob:
  pattern: "knowledge/*.yaml"
  path: "{system_path}"
```
- PASS if count >= 1

**P4: Checkpoints-Strategic**
```yaml
Grep:
  pattern: "(checkpoint|gate|GO.NO.GO|REVIEW|APPROVAL)"
  path: "{system_path}"
  glob: "**/*.md"
  output_mode: "count"
```
- PASS if count >= 2

**P5: Modular-Composition**
- PASS if agents/ and tasks/ both exist and have files

**P6: Single-Source-of-Truth**
```yaml
Glob:
  pattern: "config.yaml"
  path: "{system_path}"
```
- PASS if exists

**P8: Fail-Fast**
```yaml
Grep:
  pattern: "(error|fail|recovery|rollback)"
  path: "{system_path}"
  glob: "**/*.md"
  output_mode: "count"
```
- PASS if count > 0

**P10: Output-Driven**
```yaml
Grep:
  pattern: "outputs?:"
  path: "{system_path}"
  glob: "tasks/**/*.md"
  output_mode: "count"
```
- PASS if count > 0

**P12: Clarify-Before-Execute**
```yaml
Grep:
  pattern: "(elicit|AskUserQuestion|clarif)"
  path: "{system_path}"
  glob: "**/*.md"
  output_mode: "count"
```
- PASS if count > 0

**P18: Elicitation-Non-Negotiable**
```yaml
Grep:
  pattern: "elicit:\\s*true"
  path: "{system_path}"
  glob: "tasks/**/*.md"
  output_mode: "count"
```
- PASS if count > 0

### 5.2 Manual Checks (Review file content)

For remaining principles, read relevant files and assess:

| Principle | Check | How to Verify |
|-----------|-------|---------------|
| P7 | Progressive Disclosure | Read CLAUDE.md - has modes? |
| P9 | Context-Minimal | Read agents - selective loading? |
| P11 | Position-Aware | Critical info at top? |
| P13 | Structured SOP | Tasks have steps? |
| P14 | Scale-Adaptive | Depth matches type? |
| P15 | Testable | Success criteria defined? |
| P16 | Selective Loading | devLoadAlwaysFiles present? |
| P17 | Hooks | hooks/ directory exists? |
| P19 | SOP Depth | Matches domain type? |
| P20 | Verify Implementation | Doc matches files? |

### 5.3 Calculate Principles Score

```python
automated_checks = 10
manual_checks = 10
total_principles = 20

automated_passed = [count from automated checks]
manual_passed = [count from manual review]

PRINCIPLES = (automated_passed + manual_passed) / total_principles
PRINCIPLES_PERCENT = round(PRINCIPLES * 100)
```

**Record results:**

```yaml
principles:
  automated:
    P1_parallelism: "[PASS/FAIL]"
    P2_state: "[PASS/FAIL]"
    P3_knowledge: "[PASS/FAIL]"
    P4_checkpoints: "[PASS/FAIL]"
    P5_modular: "[PASS/FAIL]"
    P6_ssot: "[PASS/FAIL]"
    P8_failfast: "[PASS/FAIL]"
    P10_output: "[PASS/FAIL]"
    P12_clarify: "[PASS/FAIL]"
    P18_elicit: "[PASS/FAIL]"

  manual:
    P7_progressive: "[PASS/FAIL]"
    P9_context: "[PASS/FAIL]"
    P11_position: "[PASS/FAIL]"
    P13_sop: "[PASS/FAIL]"
    P14_scale: "[PASS/FAIL]"
    P15_testable: "[PASS/FAIL]"
    P16_selective: "[PASS/FAIL]"
    P17_hooks: "[PASS/FAIL]"
    P19_depth: "[PASS/FAIL]"
    P20_verify: "[PASS/FAIL]"

  FINAL_PRINCIPLES: "[CALCULATED]%"
```

**Mark todo complete, next in_progress**

---

## Step 6: Calculate Final Scores

```python
# Weighted average
COMPLETENESS_WEIGHT = 0.35
CONSISTENCY_WEIGHT = 0.35
PRINCIPLES_WEIGHT = 0.30

OVERALL = (
    COMPLETENESS_PERCENT * COMPLETENESS_WEIGHT +
    CONSISTENCY_PERCENT * CONSISTENCY_WEIGHT +
    PRINCIPLES_PERCENT * PRINCIPLES_WEIGHT
)

OVERALL_PERCENT = round(OVERALL)

# Determine status
if CONSISTENCY_PERCENT < 100:
    STATUS = "FAIL"  # Broken refs are critical
elif OVERALL_PERCENT >= 80:
    STATUS = "PASS"
elif OVERALL_PERCENT >= 60:
    STATUS = "WARNING"
else:
    STATUS = "FAIL"
```

**Mark todo complete, next in_progress**

---

## Step 7: Generate Validation Report

**Write to `{system_path}/validation-report.md`:**

```markdown
# Validation Report: {system_name}

**Generated:** {timestamp}
**GENESIS Version:** 2.0.0
**Validation Level:** {level}

---

## Summary

| Metric | Score | Status |
|--------|-------|--------|
| **Completeness** | {COMPLETENESS_PERCENT}% | {PASS/FAIL} |
| **Consistency** | {CONSISTENCY_PERCENT}% | {PASS/FAIL} |
| **Principles** | {PRINCIPLES_PERCENT}% | {PASS/FAIL} |
| **OVERALL** | **{OVERALL_PERCENT}%** | **{STATUS}** |

---

## Completeness Details

| Component | Expected | Actual | Score |
|-----------|----------|--------|-------|
| Agents | {X} | {Y} | {Y/X * 100}% |
| Tasks | {X} | {Y} | {Y/X * 100}% |
| Workflows | {X} | {Y} | {Y/X * 100}% |
| Templates | {X} | {Y} | {Y/X * 100}% |
| Checklists | {X} | {Y} | {Y/X * 100}% |
| Knowledge | {X} | {Y} | {Y/X * 100}% |

### Required Files
- [x] CLAUDE.md
- [x] config.yaml
- [x] README.md
- [ ] STATE.yaml (MISSING)

---

## Consistency Details

| Reference Type | Total | Valid | Broken |
|----------------|-------|-------|--------|
| Agent refs | {X} | {Y} | {X-Y} |
| Task refs | {X} | {Y} | {X-Y} |
| Template refs | {X} | {Y} | {X-Y} |

### Broken References
{list_of_broken_refs_or_"None found"}

---

## Principles Checklist

### Automated Checks (10/10)
- [x] P1: Parallelism-First
- [x] P2: State-Externalized
- [x] P3: Knowledge-as-Files
...

### Manual Checks (10/10)
- [x] P7: Progressive-Disclosure
- [x] P9: Context-Minimal
...

**Principles Score:** {PRINCIPLES_PERCENT}%

---

## Issues Found

### Critical (Must Fix)
{list_or_"None"}

### Warnings (Should Fix)
{list_or_"None"}

### Suggestions
{list_or_"None"}

---

## Certification

{if OVERALL >= 80 and CONSISTENCY == 100}
**STATUS: CERTIFIED**

This system meets GENESIS quality standards and is ready for use.
{else}
**STATUS: NOT CERTIFIED**

This system requires fixes before certification. See issues above.
{endif}

---

*Validated by GENESIS v2.0.0 - Automated Scoring*
```

**Write to `{system_path}/validation-summary.yaml`:**

```yaml
validation:
  system: "{system_name}"
  path: "{system_path}"
  timestamp: "{ISO timestamp}"
  genesis_version: "2.0.0"

  scores:
    completeness: {COMPLETENESS_PERCENT}
    consistency: {CONSISTENCY_PERCENT}
    principles: {PRINCIPLES_PERCENT}
    overall: {OVERALL_PERCENT}

  status: "{PASS/WARNING/FAIL}"
  certified: {true/false}

  details:
    files_expected: {N}
    files_found: {M}
    references_total: {X}
    references_valid: {Y}
    principles_passed: {P}
    principles_total: 20

  issues:
    critical: []
    warnings: []
    suggestions: []
```

**Mark all todos complete**

---

## Quick Reference

```bash
# Standard validation
/GENESIS:tasks:validate-system outputs/systems/my-system/

# Quick check
/GENESIS:tasks:validate-system outputs/systems/my-system/ --level=quick

# Comprehensive
/GENESIS:tasks:validate-system outputs/systems/my-system/ --level=comprehensive
```

---

## Thresholds

| Score | Meaning |
|-------|---------|
| >= 95% | Excellent - Ready for production |
| >= 80% | Good - Minor improvements possible |
| >= 60% | Warning - Needs attention |
| < 60% | Fail - Significant issues |

**Consistency Exception:** Must be 100% (broken refs are critical)

---

**GENESIS v2.0.0** | Automated Validation Task
**Features:** Glob counting, Grep verification, Real score calculation
**Scores:** Completeness, Consistency, Principles, Overall
