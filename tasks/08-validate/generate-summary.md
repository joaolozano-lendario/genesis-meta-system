---
task-id: generate-summary
name: "Generate System Summary"
purpose: "Create executive summary of validated system for delivery"
version: "1.0.0"
agent: system-validator

workflow-mode: batch
elicit: false
elicitation-type: minimal
user-confirmation-required: false

prerequisites:
  - "All validations complete"
  - "Validation results available"

inputs:
  - name: completeness_result
    type: file
    required: true
    description: "Completeness validation results"
  - name: consistency_result
    type: file
    required: true
    description: "Consistency validation results"
  - name: principles_result
    type: file
    required: true
    description: "Principles validation results"
  - name: architecture
    type: file
    required: true
    description: "System architecture"
  - name: generation_manifest
    type: file
    required: true
    description: "Generation manifest"

outputs:
  - path: "outputs/systems/{slug}/validation/system_summary.md"
    description: "Executive summary for delivery"
    format: md
  - path: "outputs/systems/{slug}/validation/validation_report.yaml"
    description: "Complete validation report"
    format: yaml

validation:
  success-criteria:
    - "Summary includes all scores"
    - "Recommendations provided"
    - "Next steps clear"

dependencies:
  tasks:
    - validate-system  # Invoked by
    - validate-completeness
    - validate-consistency
    - validate-principles
  templates: []
  checklists: []
  knowledge: []

human_checkpoint: false
checkpoint_type: null
---

# Generate System Summary

## Purpose

Create an executive summary of the validated system that provides a clear overview of quality, completeness, and readiness for delivery. This summary is presented during the G8 approval checkpoint.

## When to Use

**Use this task when:**
- Invoked by validate-system
- All validation sub-tasks complete
- Ready to summarize for approval

**Do NOT use when:**
- Validations incomplete
- Individual validation needed

---

## The Process

```
┌─────────────────────────────────────────────────────────────────┐
│                    GENERATE SUMMARY FLOW                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  [Load Validation Results]──►[Calculate Overall Score]         │
│                                   │                             │
│                                   ▼                             │
│                    [Determine Recommendation]                   │
│                                   │                             │
│                                   ▼                             │
│  [Generate Executive Summary]     [Generate Full Report]       │
│                                   │                             │
│                                   ▼                             │
│                    [Write Output Files]                         │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## Step 1: Load Validation Results

```python
def load_validation_results(validation_dir):
    return {
        'completeness': yaml_load(f"{validation_dir}/completeness_result.yaml"),
        'consistency': yaml_load(f"{validation_dir}/consistency_result.yaml"),
        'principles': yaml_load(f"{validation_dir}/principles_result.yaml")
    }
```

---

## Step 2: Calculate Overall Score

```python
def calculate_overall_score(results):
    # Weighted average
    completeness = results['completeness'].score.value
    consistency = results['consistency'].score.value
    principles = results['principles'].score.value

    overall = (completeness * 0.4) + (consistency * 0.3) + (principles * 0.3)

    return {
        'completeness': completeness,
        'consistency': consistency,
        'principles': principles,
        'overall': round(overall, 2)
    }
```

---

## Step 3: Determine Recommendation

```python
def determine_recommendation(scores, results):
    # Check thresholds
    completeness_pass = scores['completeness'] >= 95
    consistency_pass = scores['consistency'] == 100
    principles_pass = scores['principles'] >= 90
    overall_pass = scores['overall'] >= 90

    # Check for critical issues
    has_critical = any(
        issue.severity == 'critical'
        for result in results.values()
        for issue in result.get('issues', {}).get('critical', [])
    )

    if all([completeness_pass, consistency_pass, principles_pass, overall_pass, not has_critical]):
        return {
            'decision': 'APPROVED',
            'message': 'System meets all quality thresholds and is ready for delivery.',
            'action': 'Proceed with delivery'
        }
    elif has_critical:
        return {
            'decision': 'REJECTED',
            'message': 'Critical issues found that must be resolved.',
            'action': 'Fix critical issues and re-validate'
        }
    else:
        return {
            'decision': 'CONDITIONAL',
            'message': 'System has minor issues that should be reviewed.',
            'action': 'Review issues, decide to fix or accept'
        }
```

---

## Step 4: Generate Executive Summary

```markdown
# {System Name} - Validation Summary

**Generated:** {timestamp}
**Validator:** system-validator
**GENESIS Version:** 1.0.0

---

## Overall Assessment

### Recommendation: {APPROVED | CONDITIONAL | REJECTED}

{Recommendation message}

---

## Quality Scores

| Metric | Score | Threshold | Status |
|--------|-------|-----------|--------|
| Completeness | {N}% | ≥95% | {PASS/FAIL} |
| Consistency | {N}% | =100% | {PASS/FAIL} |
| Principles | {N}% | ≥90% | {PASS/FAIL} |
| **Overall** | **{N}%** | **≥90%** | **{PASS/FAIL}** |

---

## System Statistics

| Component | Count |
|-----------|-------|
| Total Files | {N} |
| Agents | {N} |
| Tasks | {N} |
| Workflows | {N} |
| Templates | {N} |
| Checklists | {N} |
| Knowledge Files | {N} |

---

## Domain Information

- **Domain Type:** {COGNITIVE | CREATIVE | TECHNICAL | OPERATIONAL | HYBRID}
- **Phases:** {N}
- **Gates:** {N}
- **Estimated Tasks:** {N}

---

## Validation Details

### Completeness ({N}%)

{Summary of completeness findings}

**Missing Items:** {count}
{List of missing items if any}

### Consistency ({N}%)

{Summary of consistency findings}

**Invalid References:** {count}
{List of invalid references if any}

### Principles ({N}%)

{Summary of principles adherence}

**Violations:**
{List of principle violations if any}

---

## Issues Summary

### Critical Issues ({count})
{List critical issues or "None"}

### High Priority Issues ({count})
{List high priority issues or "None"}

### Medium Priority Issues ({count})
{List medium priority issues or "None"}

---

## Recommendations

{Based on validation results}

1. {Recommendation 1}
2. {Recommendation 2}
3. {Recommendation 3}

---

## Next Steps

### If APPROVED:
1. System is ready for delivery
2. User can begin using the system
3. Consider running demo scenario

### If CONDITIONAL:
1. Review listed issues
2. Decide which to fix vs accept
3. Fix if needed, then re-validate

### If REJECTED:
1. Address critical issues first
2. Re-run generation if needed
3. Re-validate after fixes

---

## Delivery Package

Location: `outputs/systems/{slug}/`

Contents:
- `CLAUDE.md` - Main instructions
- `config.yaml` - Configuration
- `.claude/` - Claude Code integration
- `agents/` - Agent definitions
- `tasks/` - Task definitions
- `workflows/` - Workflow definitions
- `templates/` - Output templates
- `checklists/` - Validation checklists
- `knowledge/` - Knowledge base

---

*Validated by GENESIS system-validator*
*Validation completed: {timestamp}*
*Duration: {duration}*
```

---

## Step 5: Generate Full Report

```yaml
# outputs/systems/{slug}/validation/validation_report.yaml
validation_report:
  metadata:
    system: "{system_name}"
    slug: "{slug}"
    validated_at: "{timestamp}"
    validator: "system-validator"
    genesis_version: "1.0.0"
    duration: "{duration}"

  recommendation:
    decision: "APPROVED | CONDITIONAL | REJECTED"
    message: "{recommendation_message}"
    action: "{required_action}"

  scores:
    completeness:
      value: {N}
      threshold: 95
      status: "PASS | FAIL"
      weight: 0.4

    consistency:
      value: {N}
      threshold: 100
      status: "PASS | FAIL"
      weight: 0.3

    principles:
      value: {N}
      threshold: 90
      status: "PASS | FAIL"
      weight: 0.3

    overall:
      value: {N}
      threshold: 90
      status: "PASS | FAIL"

  statistics:
    total_files: {N}
    agents: {N}
    tasks: {N}
    workflows: {N}
    templates: {N}
    checklists: {N}
    knowledge: {N}

  domain:
    type: "{domain_type}"
    phases: {N}
    gates: {N}

  issues:
    critical:
      count: {N}
      items: []

    high:
      count: {N}
      items: []

    medium:
      count: {N}
      items: []

    low:
      count: {N}
      items: []

  detailed_results:
    completeness:
      $ref: "completeness_result.yaml"

    consistency:
      $ref: "consistency_result.yaml"

    principles:
      $ref: "principles_result.yaml"

  delivery:
    location: "outputs/systems/{slug}/"
    ready: true | false
    blockers: []
```

---

## Success Criteria Checklist

- [ ] All validation results loaded
- [ ] Overall score calculated
- [ ] Recommendation determined
- [ ] Executive summary generated
- [ ] Full report generated
- [ ] Files written to correct locations

---

## Error Handling

### Missing Validation Results
**Symptom:** Cannot load validation results
**Cause:** Validation sub-task failed
**Resolution:** Re-run failed validation, then summary

### Score Calculation Error
**Symptom:** Invalid score
**Cause:** Missing or invalid data
**Resolution:** Check validation results, fix and retry

---

## Notes

- **Summary Format:** Designed for G8 presentation
- **Report Format:** Machine-readable for automation
- **Recommendations:** Actionable based on results

---

## Related Tasks

- `validate-system` - Parent: orchestrates validation
- `validate-completeness` - Input: completeness results
- `validate-consistency` - Input: consistency results
- `validate-principles` - Input: principles results
