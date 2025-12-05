---
task-id: validate-system
name: "Validate Complete System"
purpose: "Comprehensive validation of the generated system"
version: "1.0.0"
agent: system-validator

workflow-mode: interactive
elicit: true
elicitation-type: guided
user-confirmation-required: true

prerequisites:
  - "Phase 7 Generation complete"
  - "All files generated"
  - "generation-manifest.yaml exists"

inputs:
  - name: generated_system
    type: directory
    required: true
    description: "Directory containing generated system"
  - name: generation_manifest
    type: file
    required: true
    description: "Manifest of generated files"
  - name: architecture
    type: file
    required: true
    description: "Original architecture specification"

outputs:
  - path: "outputs/systems/{slug}/validation/validation_report.yaml"
    description: "Detailed validation report"
    format: yaml
  - path: "outputs/systems/{slug}/validation/system_summary.md"
    description: "Executive summary for delivery"
    format: md

validation:
  success-criteria:
    - "Completeness >= 95%"
    - "Consistency = 100%"
    - "Principles >= 90%"
    - "User approved delivery (G8 passed)"

dependencies:
  tasks:
    - generate-all
  templates: []
  checklists:
    - checklists/completeness-checklist.md
    - checklists/gates/g8-validation.md
  knowledge:
    - knowledge/principles-reference.md

human_checkpoint: true
checkpoint_type: APPROVAL

checkpoints:
  - id: g8-validation
    type: APPROVAL
    after_step: 4
    blocking: true
    message: "Final approval required before delivery"
---

# Validate Complete System

## Purpose

Perform comprehensive validation of the generated system before delivery. This task orchestrates all validation sub-tasks and presents results for final approval.

## When to Use

**Use this task when:**
- Phase 7 generation is complete
- All files are generated
- Ready for final validation

**Do NOT use when:**
- Generation incomplete
- Already validated and approved
- Need specific validation only

---

## The Process

```
┌─────────────────────────────────────────────────────────────────┐
│                    VALIDATE SYSTEM FLOW                         │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  [Generated System]──►[Load Manifest]                          │
│                              │                                  │
│                              ▼                                  │
│  ┌───────────────────────────────────────────────────┐         │
│  │           PARALLEL VALIDATION BLOCK               │         │
│  │                                                   │         │
│  │  [validate-completeness]  [validate-consistency] │         │
│  │  [validate-principles]                            │         │
│  └───────────────────────────────────────────────────┘         │
│                              │                                  │
│                              ▼                                  │
│              [Aggregate Scores]                                 │
│                              │                                  │
│                              ▼                                  │
│              [generate-summary]                                 │
│                              │                                  │
│                              ▼                                  │
│              [G8: APPROVAL]──►[Deliver or Fix]                 │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## Step 1: Load Generation Manifest

Read the generation manifest to understand what was generated:

```yaml
# From generation-manifest.yaml
manifest:
  system:
    name: "{system_name}"
    slug: "{slug}"
    files_generated: N

  validation_targets:
    core_files:
      - CLAUDE.md
      - config.yaml
      - .claude/settings.local.json

    agents:
      - agents/*.md
      - .claude/commands/{System}/agents/*.md

    tasks:
      - tasks/**/*.md
      - .claude/commands/{System}/tasks/*.md

    workflows:
      - workflows/*.yaml

    support:
      - templates/**
      - checklists/**
      - knowledge/**
```

---

## Step 2: Run Parallel Validations

Invoke validation sub-tasks in parallel:

```yaml
# Parallel validation block (P1 applied)
parallel_validations:
  - task: validate-completeness
    agent: system-validator
    checks:
      - All files from manifest exist
      - No empty files
      - Required sections present

  - task: validate-consistency
    agent: system-validator
    checks:
      - All references valid
      - IDs match across files
      - No broken links

  - task: validate-principles
    agent: system-validator
    checks:
      - P1-P20 adherence
      - Anti-patterns absent
      - Best practices followed
```

---

## Step 3: Aggregate Scores

Combine validation results into overall score:

```yaml
# Validation scoring
scoring:
  completeness:
    weight: 0.4
    threshold: 95
    calculation: "(files_present / files_expected) * 100"

  consistency:
    weight: 0.3
    threshold: 100
    calculation: "(valid_references / total_references) * 100"

  principles:
    weight: 0.3
    threshold: 90
    calculation: "(principles_followed / principles_total) * 100"

  overall:
    calculation: "(completeness * 0.4) + (consistency * 0.3) + (principles * 0.3)"
    pass_threshold: 90
```

Store in validation_report.yaml:

```yaml
# outputs/systems/{slug}/validation/validation_report.yaml
validation_report:
  metadata:
    system: "{system_name}"
    validated_at: "{timestamp}"
    validator: "system-validator"

  scores:
    completeness:
      score: {N}
      threshold: 95
      status: PASS | FAIL
      details:
        files_expected: X
        files_present: Y
        missing: []

    consistency:
      score: {N}
      threshold: 100
      status: PASS | FAIL
      details:
        references_checked: X
        valid: Y
        invalid: []

    principles:
      score: {N}
      threshold: 90
      status: PASS | FAIL
      details:
        principles_checked: 20
        followed: X
        violations: []

  overall:
    score: {N}
    threshold: 90
    status: PASS | FAIL | CONDITIONAL

  recommendation:
    decision: APPROVED | CONDITIONAL | REJECTED
    notes: []
    required_fixes: []

  validation_time: "{duration}"
```

---

## Step 4: Generate Summary

Invoke generate-summary sub-task:

```markdown
# outputs/systems/{slug}/validation/system_summary.md

# {System Name} - Validation Summary

## Overview

| Metric | Score | Threshold | Status |
|--------|-------|-----------|--------|
| Completeness | {N}% | ≥95% | {status} |
| Consistency | {N}% | =100% | {status} |
| Principles | {N}% | ≥90% | {status} |
| **Overall** | **{N}%** | **≥90%** | **{status}** |

## Recommendation

**{APPROVED | CONDITIONAL | REJECTED}**

{Explanation of recommendation}

## System Statistics

- **Files Generated:** {N}
- **Agents:** {N}
- **Tasks:** {N}
- **Workflows:** {N}

## Validation Details

### Completeness
{Details of completeness check}

### Consistency
{Details of consistency check}

### Principles
{Details of principles check}

## Issues Found

{List of any issues with severity}

## Next Steps

{Recommendations based on validation result}

---

*Validated by GENESIS system-validator*
*Validation Time: {duration}*
```

---

## Step 5: Present for Approval (G8)

Present validation results for final approval:

**Summary presentation:**
```markdown
## SYSTEM VALIDATION COMPLETE

### Scores
| Metric | Score | Status |
|--------|-------|--------|
| Completeness | {N}% | {emoji} {status} |
| Consistency | {N}% | {emoji} {status} |
| Principles | {N}% | {emoji} {status} |
| **Overall** | **{N}%** | **{status}** |

### Recommendation: {RECOMMENDATION}

{Brief explanation}

### Issues (if any)
{List critical issues}
```

**Use AskUserQuestion for G8:**

```yaml
questions:
  - question: "Do you approve this system for delivery?"
    header: "Final"
    multiSelect: false
    options:
      - label: "Approve"
        description: "System approved, ready for delivery"
      - label: "Fix"
        description: "Address specific issues before delivery"
      - label: "Reject"
        description: "Major issues, needs significant rework"
```

---

## Decision Handling

### On APPROVE
```yaml
on_approve:
  actions:
    - Mark system as validated
    - Generate delivery package
    - Update manifest with approval
  output:
    status: "DELIVERED"
    location: "outputs/systems/{slug}/"
```

### On FIX
```yaml
on_fix:
  actions:
    - Collect specific issues to fix
    - Return to appropriate phase
    - Re-validate after fixes
  output:
    status: "PENDING_FIXES"
    issues: ["{issue_list}"]
```

### On REJECT
```yaml
on_reject:
  actions:
    - Log rejection reason
    - Archive current attempt
    - Determine restart point
  output:
    status: "REJECTED"
    reason: "{rejection_reason}"
```

---

## Success Criteria Checklist

- [ ] Manifest loaded successfully
- [ ] Completeness validation passed (≥95%)
- [ ] Consistency validation passed (=100%)
- [ ] Principles validation passed (≥90%)
- [ ] Overall score ≥90%
- [ ] Summary generated
- [ ] User approved delivery (G8)

---

## Error Handling

### Missing Files
**Symptom:** Files in manifest not found
**Cause:** Generation incomplete or files deleted
**Resolution:** Regenerate missing files

### Validation Failure
**Symptom:** Score below threshold
**Cause:** Quality issues in generated system
**Resolution:** Fix issues, re-validate

### Approval Timeout
**Symptom:** User doesn't respond to G8
**Cause:** Awaiting decision
**Resolution:** Wait for explicit response (P18)

---

## Notes

- **P1 Applied:** Parallel validation sub-tasks
- **P4 Applied:** G8 is critical approval gate
- **P7 Applied:** Comprehensive validation
- **P18 Applied:** Never skip final approval

---

## Related Tasks

- `generate-all` - Prerequisite: provides generated system
- `validate-completeness` - Sub-task: file completeness
- `validate-consistency` - Sub-task: reference consistency
- `validate-principles` - Sub-task: principle adherence
- `generate-summary` - Sub-task: executive summary
