---
task-id: validate-principles
name: "Validate Principles Adherence"
purpose: "Check that the generated system follows GENESIS principles"
version: "1.0.0"
agent: system-validator

workflow-mode: batch
elicit: false
elicitation-type: minimal
user-confirmation-required: false

prerequisites:
  - "Generated system exists"
  - "Completeness and consistency passed"

inputs:
  - name: generated_system
    type: directory
    required: true
    description: "Directory containing generated system"
  - name: principles_reference
    type: file
    required: true
    description: "GENESIS principles reference"

outputs:
  - path: ".meta-sistema/validation/principles_result.yaml"
    description: "Principles validation results"
    format: yaml

validation:
  success-criteria:
    - "P1-P20 checked"
    - "Anti-patterns absent"
    - "Score >= 90%"

dependencies:
  tasks:
    - validate-system  # Invoked by
    - validate-completeness
    - validate-consistency
  templates: []
  checklists:
    - checklists/completeness-checklist.md
  knowledge:
    - knowledge/principles-reference.md

human_checkpoint: false
checkpoint_type: null
---

# Validate Principles Adherence

## Purpose

Verify that the generated system follows GENESIS principles (P1-P20). This validation checks both positive adherence and absence of anti-patterns.

## When to Use

**Use this task when:**
- Invoked by validate-system
- Completeness and consistency passed
- Checking principle adherence

**Do NOT use when:**
- Basic validation not yet done
- Only need file checks

---

## The Process

```
┌─────────────────────────────────────────────────────────────────┐
│                    PRINCIPLES CHECK FLOW                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  [Load Principles]──►[Check Each Principle]                    │
│                                                                 │
│  [P1: Parallelism-First]                                       │
│  [P2: State-Externalized]                                      │
│  [P4: Checkpoints-Strategic]                                   │
│  [P7: Completeness]                                            │
│  [P8: Unique-IDs]                                              │
│  [P12: Clarify-Before-Execute]                                 │
│  [P18: Elicitation-Non-Negotiable]                             │
│  ... (all 20 principles)                                       │
│                                                                 │
│  [Check Anti-Patterns]                                          │
│                                                                 │
│                          │                                      │
│                          ▼                                      │
│              [Calculate Score]──►[Report]                      │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## Principle Checks

### P1: Parallelism-First
```yaml
check_P1:
  description: "Independent tasks identified and parallelized"

  indicators:
    positive:
      - "parallel_blocks defined in workflows"
      - "Task tool patterns documented"
      - "Independent tasks not serialized unnecessarily"

    negative:
      - "All tasks strictly sequential"
      - "No parallel_blocks defined"

  validation:
    - check: "workflows/main-workflow.yaml has parallel_blocks"
    - check: "At least one parallel block exists"
    - check: "Phase 6 and 7 tasks designed for parallel execution"
```

### P2: State-Externalized
```yaml
check_P2:
  description: "All state stored in files, not memory"

  indicators:
    positive:
      - "session-state.yaml referenced"
      - "YAML/JSON for all state"
      - "State recovery documented"

    negative:
      - "In-memory state mentioned"
      - "No state persistence"

  validation:
    - check: "Session state management documented"
    - check: "State files defined in config.yaml"
    - check: "Recovery mechanism exists"
```

### P4: Checkpoints-Strategic
```yaml
check_P4:
  description: "Human checkpoints at critical decisions"

  indicators:
    positive:
      - "Gates defined between phases"
      - "GO_NO_GO for critical decisions"
      - "REVIEW for quality checks"
      - "APPROVAL for delivery"

    negative:
      - "No gates defined"
      - "Auto-proceed on critical paths"

  validation:
    - check: "G0-G8 gates exist"
    - check: "Critical phases have GO_NO_GO gates"
    - check: "Final gate is APPROVAL type"
```

### P7: Completeness
```yaml
check_P7:
  description: "Complete outputs, no placeholders"

  indicators:
    positive:
      - "All fields populated"
      - "No TODO comments"
      - "No placeholder syntax"

    negative:
      - "{{...}} placeholder patterns"
      - "TODO/FIXME comments"
      - "Empty sections"

  validation:
    - check: "No {{...}} patterns in output files"
    - check: "No TODO/FIXME comments"
    - check: "All required sections present"
```

### P8: Unique-IDs
```yaml
check_P8:
  description: "All entities have unique identifiers"

  indicators:
    positive:
      - "Consistent ID naming pattern"
      - "No duplicate IDs"
      - "IDs follow conventions"

    negative:
      - "Duplicate IDs"
      - "Inconsistent naming"

  validation:
    - check: "All agent IDs unique"
    - check: "All task IDs unique"
    - check: "IDs follow {verb}-{noun} pattern"
```

### P12: Clarify-Before-Execute
```yaml
check_P12:
  description: "Clarification before action on ambiguous items"

  indicators:
    positive:
      - "Elicitation in Phase 0"
      - "AskUserQuestion patterns used"
      - "Clarification before classification"

    negative:
      - "Assumptions made without asking"
      - "No elicitation patterns"

  validation:
    - check: "Phase 0 tasks have elicit: true"
    - check: "AskUserQuestion patterns documented"
    - check: "Gap identification before proceeding"
```

### P18: Elicitation-Non-Negotiable
```yaml
check_P18:
  description: "Critical checkpoints never skipped"

  indicators:
    positive:
      - "blocking: true on GO_NO_GO gates"
      - "user-confirmation-required on critical tasks"
      - "No skip mechanism for critical gates"

    negative:
      - "skip_allowed: true on critical gates"
      - "Auto-approve on critical decisions"

  validation:
    - check: "Critical gates have blocking: true"
    - check: "No skip mechanism documented"
    - check: "Timeout handling waits for response"
```

---

## Additional Principles Check

```yaml
principles_to_check:
  - id: P3
    name: "Progress-Visible"
    check: "Progress indicators exist"

  - id: P5
    name: "Inputs-Validated"
    check: "Input validation in tasks"

  - id: P6
    name: "Outputs-Typed"
    check: "Output formats defined"

  - id: P9
    name: "Fail-Fast"
    check: "Error handling defined"

  - id: P10
    name: "Recovery-Possible"
    check: "Recovery mechanisms exist"

  - id: P11
    name: "Boundaries-Clear"
    check: "Agent boundaries defined"

  - id: P13
    name: "Context-Preserved"
    check: "Handoffs include context"

  - id: P14
    name: "Templates-Reusable"
    check: "Templates exist and referenced"

  - id: P15
    name: "Knowledge-Centralized"
    check: "Knowledge base exists"

  - id: P16
    name: "Checklists-Enforced"
    check: "Checklists at gates"

  - id: P17
    name: "Logs-Detailed"
    check: "Logging configured"

  - id: P19
    name: "Version-Tracked"
    check: "Versions in frontmatter"

  - id: P20
    name: "Docs-Current"
    check: "CLAUDE.md complete"
```

---

## Anti-Pattern Detection

Check for known anti-patterns:

```yaml
anti_patterns:
  - name: "Skip Checkpoint"
    pattern: "skip_allowed: true"
    locations: ["gates", "checkpoints"]
    severity: critical

  - name: "Assume Classification"
    pattern: "No elicitation in Phase 0-1"
    locations: ["tasks/00-*", "tasks/01-*"]
    severity: high

  - name: "Broken References"
    pattern: "Reference to non-existent entity"
    locations: ["all files"]
    severity: critical

  - name: "Over-Engineering"
    pattern: "Excessive components for domain"
    locations: ["architecture"]
    severity: medium

  - name: "Under-Specification"
    pattern: "Tasks without inputs/outputs"
    locations: ["tasks/**"]
    severity: high

  - name: "Ignore STATE"
    pattern: "No STATE.yaml reference"
    locations: ["CLAUDE.md"]
    severity: medium

  - name: "Placeholder Values"
    pattern: "{{.*}}"
    locations: ["all output files"]
    severity: critical

  - name: "Empty Sections"
    pattern: "## Section\n\n## Next Section"
    locations: ["*.md"]
    severity: medium
```

---

## Calculate Score

```python
def calculate_principles_score(principle_results, anti_pattern_results):
    # Count principle adherence
    principles_total = 20
    principles_followed = sum(1 for p in principle_results if p.followed)

    # Anti-pattern penalty
    critical_violations = sum(1 for a in anti_pattern_results
                             if a.found and a.severity == 'critical')
    high_violations = sum(1 for a in anti_pattern_results
                         if a.found and a.severity == 'high')

    # Base score from principles
    base_score = (principles_followed / principles_total) * 100

    # Apply penalties
    penalty = (critical_violations * 10) + (high_violations * 5)

    final_score = max(0, base_score - penalty)
    return round(final_score, 2)
```

---

## Generate Report

```yaml
# .meta-sistema/validation/principles_result.yaml
principles_result:
  metadata:
    validated_at: "{timestamp}"
    system: "{system_slug}"

  score:
    value: {N}
    threshold: 90
    status: PASS | FAIL

  summary:
    principles_total: 20
    principles_followed: {N}
    anti_patterns_found: {N}
    penalties_applied: {N}

  principle_details:
    P1:
      name: "Parallelism-First"
      followed: true | false
      evidence: "{what was found}"
      notes: "{any issues}"

    P2:
      name: "State-Externalized"
      followed: true | false
      evidence: "{what was found}"
      notes: "{any issues}"

    # Continue for all 20 principles...

  anti_patterns:
    - pattern: "Skip Checkpoint"
      found: true | false
      location: "{where found}"
      severity: critical

    - pattern: "Placeholder Values"
      found: true | false
      location: "{where found}"
      severity: critical

    # Continue for all anti-patterns...

  issues:
    critical:
      - "{Critical issue description}"
    high:
      - "{High severity issue}"
    medium:
      - "{Medium severity issue}"

  recommendations:
    - "{Recommendation based on findings}"
```

---

## Success Criteria Checklist

- [ ] All 20 principles checked
- [ ] Critical principles (P1, P4, P12, P18) followed
- [ ] No critical anti-patterns
- [ ] Score >= 90%

---

## Error Handling

### Critical Principle Violation
**Symptom:** P4, P12, or P18 not followed
**Cause:** Missing checkpoints or elicitation
**Resolution:** Add missing checkpoints, cannot proceed

### Anti-Pattern Found
**Symptom:** Known anti-pattern detected
**Cause:** Generation issue
**Resolution:** Fix anti-pattern, regenerate if needed

---

## Notes

- **Score Threshold:** 90% allows minor deviations
- **Critical Principles:** P4, P12, P18 are non-negotiable
- **Anti-Pattern Penalties:** Critical = 10pts, High = 5pts

---

## Related Tasks

- `validate-system` - Parent: orchestrates validation
- `validate-completeness` - Related: file checks
- `validate-consistency` - Related: reference checks
