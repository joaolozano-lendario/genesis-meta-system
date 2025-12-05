---
# ============================================
# TASK IDENTIFICATION
# ============================================
task-id: {{TASK_ID}}
name: "{{TASK_NAME}}"
purpose: "{{TASK_PURPOSE}}"
version: {{TASK_VERSION}}
agent: {{AGENT_ID}}

# ============================================
# WORKFLOW CONFIGURATION
# ============================================
workflow-mode: {{WORKFLOW_MODE}}  # interactive | batch | query
elicit: {{ELICIT}}                # true | false
elicitation-type: {{ELICITATION_TYPE}}  # guided | wizard | freeform
user-confirmation-required: {{USER_CONFIRMATION_REQUIRED}}

# ============================================
# PREREQUISITES
# ============================================
prerequisites:
  {{#EACH_PREREQUISITES}}
  - "{{PREREQUISITE}}"
  {{/EACH_PREREQUISITES}}

# ============================================
# INPUTS
# ============================================
inputs:
  {{#EACH_INPUTS}}
  - name: {{INPUT_NAME}}
    type: {{INPUT_TYPE}}  # string | enum | number | file | text | array | boolean
    required: {{INPUT_REQUIRED}}
    description: "{{INPUT_DESCRIPTION}}"
    {{#IF_INPUT_OPTIONS}}
    options:
      {{#EACH_INPUT_OPTIONS}}
      - {{OPTION}}
      {{/EACH_INPUT_OPTIONS}}
    {{/IF_INPUT_OPTIONS}}
    {{#IF_INPUT_DEFAULT}}
    default: {{INPUT_DEFAULT}}
    {{/IF_INPUT_DEFAULT}}
    {{#IF_INPUT_VALIDATION}}
    validation: "{{INPUT_VALIDATION}}"
    {{/IF_INPUT_VALIDATION}}
  {{/EACH_INPUTS}}

# ============================================
# OUTPUTS
# ============================================
outputs:
  {{#EACH_OUTPUTS}}
  - path: "{{OUTPUT_PATH}}"
    description: "{{OUTPUT_DESCRIPTION}}"
    format: {{OUTPUT_FORMAT}}  # yaml | json | md | code
  {{/EACH_OUTPUTS}}

# ============================================
# VALIDATION
# ============================================
validation:
  success-criteria:
    {{#EACH_SUCCESS_CRITERIA}}
    - "{{CRITERION}}"
    {{/EACH_SUCCESS_CRITERIA}}

# ============================================
# DEPENDENCIES
# ============================================
dependencies:
  {{#IF_TASK_DEPS}}
  tasks:
    {{#EACH_TASK_DEPS}}
    - {{TASK_DEP}}
    {{/EACH_TASK_DEPS}}
  {{/IF_TASK_DEPS}}
  {{#IF_TEMPLATE_DEPS}}
  templates:
    {{#EACH_TEMPLATE_DEPS}}
    - {{TEMPLATE_DEP}}
    {{/EACH_TEMPLATE_DEPS}}
  {{/IF_TEMPLATE_DEPS}}
  {{#IF_CHECKLIST_DEPS}}
  checklists:
    {{#EACH_CHECKLIST_DEPS}}
    - {{CHECKLIST_DEP}}
    {{/EACH_CHECKLIST_DEPS}}
  {{/IF_CHECKLIST_DEPS}}
  {{#IF_DATA_DEPS}}
  data:
    {{#EACH_DATA_DEPS}}
    - {{DATA_DEP}}
    {{/EACH_DATA_DEPS}}
  {{/IF_DATA_DEPS}}

# ============================================
# ESTIMATION
# ============================================
{{#IF_ESTIMATION}}
estimated-duration: "{{ESTIMATED_DURATION}}"
token-estimation:
  input: {{TOKEN_INPUT}}
  processing: {{TOKEN_PROCESSING}}
  output: {{TOKEN_OUTPUT}}
{{/IF_ESTIMATION}}

# ============================================
# CHECKPOINTS
# ============================================
{{#IF_CHECKPOINTS}}
checkpoints:
  {{#EACH_CHECKPOINTS}}
  - id: {{CHECKPOINT_ID}}
    type: {{CHECKPOINT_TYPE}}  # GO_NO-GO | REVIEW | APPROVAL
    after_step: {{AFTER_STEP}}
    blocking: {{BLOCKING}}
    message: "{{CHECKPOINT_MESSAGE}}"
  {{/EACH_CHECKPOINTS}}
{{/IF_CHECKPOINTS}}
---

# {{TASK_NAME}}

## Purpose

{{TASK_DESCRIPTION}}

## When to Use

**Use this task when:**
{{#EACH_USE_CASES}}
- {{USE_CASE}}
{{/EACH_USE_CASES}}

**Do NOT use when:**
{{#EACH_NON_USE_CASES}}
- {{NON_USE_CASE}}
{{/EACH_NON_USE_CASES}}

---

## The Process

```
{{PROCESS_DIAGRAM}}
```

---

{{#IF_ELICIT}}
## Step 0: Elicitation

### 0.1 Gather Required Information

**Present to user:**
```markdown
{{ELICITATION_PROMPT}}
```

### 0.2 Validate Inputs

Before proceeding, verify:
{{#EACH_INPUT_VALIDATIONS}}
- [ ] {{INPUT_VALIDATION}}
{{/EACH_INPUT_VALIDATIONS}}

---
{{/IF_ELICIT}}

## Step 1: {{STEP_1_NAME}}

### 1.1 {{STEP_1_1_NAME}}

{{STEP_1_1_INSTRUCTIONS}}

{{#IF_STEP_1_1_OUTPUT}}
**Output format:**
```{{STEP_1_1_OUTPUT_FORMAT}}
{{STEP_1_1_OUTPUT_TEMPLATE}}
```
{{/IF_STEP_1_1_OUTPUT}}

### 1.2 {{STEP_1_2_NAME}}

{{STEP_1_2_INSTRUCTIONS}}

---

## Step 2: {{STEP_2_NAME}}

### 2.1 {{STEP_2_1_NAME}}

{{STEP_2_1_INSTRUCTIONS}}

### 2.2 {{STEP_2_2_NAME}}

{{STEP_2_2_INSTRUCTIONS}}

---

{{#IF_CHECKPOINT_1}}
## HUMAN CHECKPOINT: {{CHECKPOINT_1_NAME}}

Present to user:

```markdown
## {{CHECKPOINT_1_TITLE}}

### Summary
{{CHECKPOINT_1_SUMMARY}}

### Validation Questions

1. {{CHECKPOINT_1_QUESTION_1}}
2. {{CHECKPOINT_1_QUESTION_2}}
3. {{CHECKPOINT_1_QUESTION_3}}

### Actions

1. **APPROVE** - Proceed to next step
2. **REVISE** - Modify specific items
3. **RESTART** - Re-execute from beginning

---

**GATE:** Awaiting your decision before proceeding.
```
{{/IF_CHECKPOINT_1}}

---

## Step 3: {{STEP_3_NAME}}

### 3.1 {{STEP_3_1_NAME}}

{{STEP_3_1_INSTRUCTIONS}}

### 3.2 {{STEP_3_2_NAME}}

{{STEP_3_2_INSTRUCTIONS}}

---

## Final Output: {{OUTPUT_NAME}}

```{{OUTPUT_FORMAT}}
{{OUTPUT_TEMPLATE}}
```

---

## Success Criteria Checklist

{{#EACH_SUCCESS_CRITERIA}}
- [ ] {{CRITERION}}
{{/EACH_SUCCESS_CRITERIA}}

---

## Error Handling

{{#EACH_ERROR_CASES}}
### {{ERROR_CASE_NAME}}

**Symptom:** {{ERROR_SYMPTOM}}
**Cause:** {{ERROR_CAUSE}}
**Resolution:** {{ERROR_RESOLUTION}}

{{/EACH_ERROR_CASES}}

---

## Notes

{{#EACH_NOTES}}
- **{{NOTE_TITLE}}:** {{NOTE_CONTENT}}
{{/EACH_NOTES}}

---

## Related Tasks

{{#EACH_RELATED_TASKS}}
- `{{RELATED_TASK_ID}}` - {{RELATED_TASK_DESCRIPTION}}
{{/EACH_RELATED_TASKS}}

---

*Task template generated by GENESIS Meta-System*
*Based on: MMOS + Sintetica Factory task patterns*
