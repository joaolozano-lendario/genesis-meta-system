---
task-id: run-tests
name: Run GENESIS Test Suite
agent: system-validator
version: 2.0.0
purpose: Execute comprehensive tests to validate GENESIS functionality

workflow-mode: interactive
elicit: false
user-confirmation-required: false

outputs:
  - path: "expansion-packs/meta-sistema/test-results.md"
    description: Test execution results
---

# Run GENESIS Test Suite

## Purpose

Execute a comprehensive test suite to validate that GENESIS is functioning correctly. Tests cover system generation, validation, and all utilities.

## Test Categories

1. **Smoke Tests** - Basic functionality
2. **Generation Tests** - System generation pipeline
3. **Validation Tests** - Scoring and validation
4. **Utility Tests** - Helper commands
5. **Integration Tests** - End-to-end flows

---

## Execution

**Step 1: Initialize test tracking**

```yaml
TodoWrite:
  todos:
    - content: "Run smoke tests"
      status: "in_progress"
      activeForm: "Running smoke tests"
    - content: "Run generation tests"
      status: "pending"
      activeForm: "Running generation tests"
    - content: "Run validation tests"
      status: "pending"
      activeForm: "Running validation tests"
    - content: "Run utility tests"
      status: "pending"
      activeForm: "Running utility tests"
    - content: "Generate test report"
      status: "pending"
      activeForm: "Generating test report"
```

---

## Test 1: Smoke Tests

### 1.1 Verify GENESIS files exist

```yaml
Glob:
  pattern: "expansion-packs/meta-sistema/STATE.yaml"
```
- **PASS** if file exists

### 1.2 Verify slash commands exist

```yaml
Glob:
  pattern: ".claude/commands/GENESIS/tasks/*.md"
```
- **PASS** if count >= 5

### 1.3 Verify skill exists

```yaml
Glob:
  pattern: ".claude/skills/genesis-core.md"
```
- **PASS** if file exists

### 1.4 Verify knowledge files

```yaml
Glob:
  pattern: "expansion-packs/meta-sistema/knowledge/*.yaml"
```
- **PASS** if count >= 10

### 1.5 Verify templates

```yaml
Glob:
  pattern: "expansion-packs/meta-sistema/templates/**/*.md"
```
- **PASS** if count >= 4

**Mark smoke tests complete, next in_progress**

---

## Test 2: Generation Tests

### 2.1 Verify generate-system.md is v2.0.0

```yaml
Grep:
  pattern: "version: 2.0.0"
  path: ".claude/commands/GENESIS/tasks/generate-system.md"
  output_mode: "count"
```
- **PASS** if count >= 1

### 2.2 Verify TodoWrite integration

```yaml
Grep:
  pattern: "TodoWrite"
  path: ".claude/commands/GENESIS/tasks/generate-system.md"
  output_mode: "count"
```
- **PASS** if count >= 3

### 2.3 Verify AskUserQuestion integration

```yaml
Grep:
  pattern: "AskUserQuestion"
  path: ".claude/commands/GENESIS/tasks/generate-system.md"
  output_mode: "count"
```
- **PASS** if count >= 4

### 2.4 Verify Task tool instructions

```yaml
Grep:
  pattern: "(Task tool|parallel)"
  path: ".claude/commands/GENESIS/tasks/generate-system.md"
  output_mode: "count"
```
- **PASS** if count >= 2

### 2.5 Verify extended thinking triggers

```yaml
Grep:
  pattern: "(Extended Thinking|extended thinking)"
  path: ".claude/commands/GENESIS/tasks/generate-system.md"
  output_mode: "count"
```
- **PASS** if count >= 2

**Mark generation tests complete, next in_progress**

---

## Test 3: Validation Tests

### 3.1 Verify validate-system.md is v2.0.0

```yaml
Grep:
  pattern: "version: 2.0.0"
  path: ".claude/commands/GENESIS/tasks/validate-system.md"
  output_mode: "count"
```
- **PASS** if count >= 1

### 3.2 Verify Glob scoring instructions

```yaml
Grep:
  pattern: "Glob"
  path: ".claude/commands/GENESIS/tasks/validate-system.md"
  output_mode: "count"
```
- **PASS** if count >= 5

### 3.3 Verify Grep verification instructions

```yaml
Grep:
  pattern: "Grep"
  path: ".claude/commands/GENESIS/tasks/validate-system.md"
  output_mode: "count"
```
- **PASS** if count >= 5

### 3.4 Verify scoring formulas

```yaml
Grep:
  pattern: "(COMPLETENESS|CONSISTENCY|PRINCIPLES)"
  path: ".claude/commands/GENESIS/tasks/validate-system.md"
  output_mode: "count"
```
- **PASS** if count >= 6

### 3.5 Test validation on demo system

If demo exists at `expansion-packs/meta-sistema/demos/demo-01-growth-os/`:

```yaml
Glob:
  pattern: "generated-system/CLAUDE.md"
  path: "expansion-packs/meta-sistema/demos/demo-01-growth-os"
```
- **PASS** if demo system exists

**Mark validation tests complete, next in_progress**

---

## Test 4: Utility Tests

### 4.1 Verify list-systems.md exists

```yaml
Glob:
  pattern: ".claude/commands/GENESIS/tasks/list-systems.md"
```
- **PASS** if file exists

### 4.2 Verify show-system.md exists

```yaml
Glob:
  pattern: ".claude/commands/GENESIS/tasks/show-system.md"
```
- **PASS** if file exists

### 4.3 Verify export-system.md exists

```yaml
Glob:
  pattern: ".claude/commands/GENESIS/tasks/export-system.md"
```
- **PASS** if file exists

### 4.4 Verify delete-system.md exists

```yaml
Glob:
  pattern: ".claude/commands/GENESIS/tasks/delete-system.md"
```
- **PASS** if file exists

### 4.5 Verify hooks installed

```yaml
Glob:
  pattern: ".git/hooks/pre-commit"
```
- **PASS** if file exists (not .sample)

**Mark utility tests complete, next in_progress**

---

## Test Results Calculation

```python
total_tests = 20  # 5 smoke + 5 generation + 5 validation + 5 utility
passed_tests = [count of PASS results]

TEST_SCORE = (passed_tests / total_tests) * 100

if TEST_SCORE >= 95:
    STATUS = "EXCELLENT"
elif TEST_SCORE >= 80:
    STATUS = "GOOD"
elif TEST_SCORE >= 60:
    STATUS = "NEEDS_WORK"
else:
    STATUS = "FAILING"
```

---

## Generate Test Report

Write to `expansion-packs/meta-sistema/test-results.md`:

```markdown
# GENESIS Test Results

**Run Date:** {timestamp}
**GENESIS Version:** 2.0.0

---

## Summary

| Metric | Value |
|--------|-------|
| **Total Tests** | 20 |
| **Passed** | {N} |
| **Failed** | {N} |
| **Score** | {SCORE}% |
| **Status** | {STATUS} |

---

## Test Results by Category

### Smoke Tests (5/5)
- [x] 1.1 STATE.yaml exists
- [x] 1.2 Slash commands exist (count: {N})
- [x] 1.3 Skill exists
- [x] 1.4 Knowledge files exist (count: {N})
- [x] 1.5 Templates exist (count: {N})

### Generation Tests (5/5)
- [x] 2.1 generate-system.md v2.0.0
- [x] 2.2 TodoWrite integration
- [x] 2.3 AskUserQuestion integration
- [x] 2.4 Task tool instructions
- [x] 2.5 Extended thinking triggers

### Validation Tests (5/5)
- [x] 3.1 validate-system.md v2.0.0
- [x] 3.2 Glob scoring instructions
- [x] 3.3 Grep verification instructions
- [x] 3.4 Scoring formulas defined
- [x] 3.5 Demo system exists

### Utility Tests (5/5)
- [x] 4.1 list-systems.md exists
- [x] 4.2 show-system.md exists
- [x] 4.3 export-system.md exists
- [x] 4.4 delete-system.md exists
- [x] 4.5 Hooks installed

---

## Failed Tests

{list of failed tests with details, or "None"}

---

## Recommendations

{if any tests failed, provide recommendations}

---

## Certification Status

{if SCORE >= 95}
**GENESIS is CERTIFIED for production use.**
{else}
**GENESIS requires fixes before certification.**
{endif}

---

*Test suite executed by GENESIS v2.0.0*
```

**Mark all todos complete**

---

## Quick Reference

```bash
# Run all tests
/GENESIS:tasks:run-tests

# View results
cat expansion-packs/meta-sistema/test-results.md
```

---

**GENESIS v2.0.0** | Test Suite
**Tests:** Smoke, Generation, Validation, Utility
**Total:** 20 tests
