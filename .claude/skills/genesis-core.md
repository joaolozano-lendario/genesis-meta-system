---
name: genesis-core
description: Core knowledge for generating Claude Code Native systems with GENESIS v2.0 (State-of-Art). Auto-loads principles, anti-patterns, generation patterns, and 11 slash commands.
whenToUse: |
  Use when user wants to generate, create, validate, or manage Claude Code Native systems.
  Activate on keywords: generate system, create system, new system, systematize,
  build system, meta-system, genesis, domain brief, validate system, list systems.
license: MIT
metadata:
  version: "2.0.0"
  author: "GENESIS Meta-Sistema"
  created: "2025-12-04"
  updated: "2025-12-04"
  state-of-art: true
---

# GENESIS Core Knowledge

> Auto-loaded knowledge for Claude Code Native system generation

---

## Quick Start

**To generate a new system:**
```
/GENESIS:tasks:generate-system
```

**To check status:**
```
/GENESIS:tasks:check-status
```

---

## The 20 Fundamental Principles

### Critical Principles (Must Follow)

| # | Principle | What It Means |
|---|-----------|---------------|
| **P1** | Parallelism-First | Tasks that CAN run parallel MUST run parallel |
| **P2** | State-Externalized | All state in files (YAML/JSON), never "memory" |
| **P4** | Checkpoints-Strategic | Human validation at irreversible decisions |
| **P12** | Clarify-Before-Execute | Ask before assuming on ambiguous tasks |
| **P18** | Elicitation-Non-Negotiable | NEVER skip elicitation "for efficiency" |

### Structural Principles (P1-P10)

- **P3**: Knowledge-as-Files - Knowledge in readable files
- **P5**: Modular-Composition - Independent, reusable modules
- **P6**: Single-Source-of-Truth - One canonical source, derivatives generated
- **P7**: Progressive-Disclosure - Reveal complexity progressively
- **P8**: Fail-Fast-Recover-Gracefully - Detect early, recover clearly
- **P9**: Context-Minimal - Load only necessary context
- **P10**: Output-Driven - Define output first, work backwards

### Operational Principles (P11-P20)

- **P11**: Position-Aware - Critical info at start/end, not middle
- **P13**: Structured-SOP-Sequences - Codify as prompt sequences
- **P14**: Scale-Adaptive-Depth - Planning depth matches complexity
- **P15**: Testable-by-Construction - Enable automatic test generation
- **P16**: Selective-Loading-by-Role - Each agent loads relevant context
- **P17**: Hooks-as-Executable-Checklists - Automate quality gates
- **P19**: SOP-Depth-Matches-Complexity - COGNITIVE=6-8, CREATIVE=3-4, OPERATIONAL=1-2
- **P20**: Verify-Implementation - Doc must match reality

### Meta-Principles (M1-M5)

- **M1**: Principles-are-Tools - Use judgment when they conflict
- **M2**: Simplicity-is-a-Feature - Simplest solution wins
- **M3**: Feedback-Precedes-Optimization - Don't optimize without data
- **M4**: Documentation-is-Code - Docs are part of the system
- **M5**: Systems-Evolve - Design for change

---

## Domain Types

### COGNITIVE (Deep Reasoning)
- **Characteristics:** Personality modeling, expert simulation, complex reasoning
- **Agent Count:** 6-8
- **SOP Depth:** Deep (6-8 prompts per task)
- **Examples:** MMOS (mind cloning), expert advisors

### CREATIVE (Content Generation)
- **Characteristics:** Content creation, design, narrative
- **Agent Count:** 4-6
- **SOP Depth:** Medium (3-4 prompts per task)
- **Examples:** Sintetica Factory, course generation

### OPERATIONAL (Process Automation)
- **Characteristics:** Workflows, automation, process
- **Agent Count:** 3-4
- **SOP Depth:** Light (1-2 prompts per task)
- **Examples:** CI/CD systems, data pipelines

### HYBRID (Mixed)
- **Characteristics:** Combines types above
- **Agent Count:** Varies by mix
- **SOP Depth:** Varies by component
- **Examples:** GENESIS itself (COGNITIVE + TECHNICAL)

---

## 8-Phase Generation Pipeline

```
P0: INTERPRET   → G0 → Extract requirements from brief
P1: CLASSIFY    → G1 → Determine domain type
P2: STRUCTURE   → G2 → Design system architecture
P3: AGENTS      → G3 → Generate specialized agents
P4: WORKFLOWS   → G4 → Create orchestration workflows
P5: TASKS       → G5 → Generate executable tasks
P6: SUPPORT     → G6 → Create CLAUDE.md, config, etc.
P7: GENERATE    → G7 → Assemble complete system
P8: VALIDATE    → G8 → Quality assurance
```

**Each Gate (Gn) must pass before next phase starts.**

---

## Anti-Patterns (NEVER Do These)

### Skip-Checkpoint
**Problem:** Skipping human checkpoints "for efficiency"
**Why Bad:** Critical decisions made without validation
**Fix:** P18 - Elicitation is non-negotiable

### Assume-Classification
**Problem:** Classifying domain without user confirmation
**Why Bad:** Wrong domain type → wrong architecture
**Fix:** P4 - Checkpoint at G1 for classification

### Broken-References
**Problem:** References to components that don't exist
**Why Bad:** System fails at runtime
**Fix:** P20 - Verify all references before G8

### Over-Engineering
**Problem:** More components than necessary
**Why Bad:** Maintenance burden, complexity
**Fix:** M2 - Simplest solution that works

### Under-Specification
**Problem:** Tasks without clear inputs/outputs
**Why Bad:** Execution fails, unclear expectations
**Fix:** P10 - Output-driven design

### Monolithic-Agents
**Problem:** One agent doing everything
**Why Bad:** Hard to maintain, test, extend
**Fix:** P5 - Modular composition

### Hardcoded-Values
**Problem:** Values in code instead of config
**Why Bad:** Can't change without code changes
**Fix:** P6 - Single source of truth in config

### Missing-State
**Problem:** State in "memory" not files
**Why Bad:** Lost on session end, can't resume
**Fix:** P2 - State externalized in YAML

---

## Component Templates Quick Reference

### Agent Template Structure
```yaml
agent:
  name: ""
  id: ""
  whenToUse: ""
persona:
  role: ""
  style: ""
  identity: ""
devLoadAlwaysFiles: []
IDE-FILE-RESOLUTION: {}
```

### Task Template Structure
```yaml
task-id: ""
name: ""
agent: ""
purpose: ""
inputs: []
outputs: []
validation:
  success-criteria: []
```

### Workflow Template Structure
```yaml
workflow-id: ""
name: ""
phases: []
gates: []
checkpoints: []
```

---

## Validation Checklist

Before marking system complete:

### Structure (Required)
- [ ] agents/ directory exists with agents
- [ ] tasks/ directory exists with tasks
- [ ] workflows/ directory exists with workflows
- [ ] CLAUDE.md exists and complete
- [ ] config.yaml exists with correct paths

### References (Required)
- [ ] All agent references resolve
- [ ] All task references resolve
- [ ] All file paths valid

### Principles (80% Required)
- [ ] P2: State files exist
- [ ] P4: Checkpoints at decisions
- [ ] P12: Elicitation in tasks
- [ ] P18: No skip_elicitation

### Quality
- [ ] Score >= 80%
- [ ] Zero critical failures
- [ ] User approved

---

## Quick Commands (11 total)

### Core Commands (v2.0.0 State-of-Art)

| Command | Purpose |
|---------|---------|
| `/GENESIS:tasks:generate-system` | **Generate new system** (TodoWrite, AskUserQuestion, Task tool) |
| `/GENESIS:tasks:validate-system` | **Validate with real scoring** (Glob/Grep automated) |

### Management Commands

| Command | Purpose |
|---------|---------|
| `/GENESIS:tasks:list-systems` | List all generated systems |
| `/GENESIS:tasks:show-system` | Show system details |
| `/GENESIS:tasks:export-system` | Export for deployment |
| `/GENESIS:tasks:delete-system` | Delete system (with confirmation) |

### Control Commands

| Command | Purpose |
|---------|---------|
| `/GENESIS:tasks:check-status` | Show current status |
| `/GENESIS:tasks:resume-generation` | Resume interrupted |
| `/GENESIS:tasks:abort-generation` | Abort generation |
| `/GENESIS:tasks:run-tests` | Run test suite (20 tests) |

### Agent Activation

| Command | Purpose |
|---------|---------|
| `@meta-orchestrator` | Activate orchestrator agent |

---

## Key Files

| File | Purpose |
|------|---------|
| `STATE.yaml` | Current system state |
| `CLAUDE.md` | System entry point |
| `config.yaml` | System configuration |
| `ops/checklists/never-forget.md` | Critical rules |
| `knowledge/principles-reference.md` | Full principles |
| `knowledge/domain-types.yaml` | Domain classification |

---

## Scoring

**Principles Score Calculation:**
- Each principle: 2 points (full), 1 point (partial), 0 (missing)
- Total: 40 points possible
- Formula: `(total_points / 40) * 100`
- Threshold: 80% minimum

---

---

## State-of-Art Features (v2.0.0)

| Feature | Where Used |
|---------|------------|
| **TodoWrite** | generate-system (11 items), run-tests |
| **AskUserQuestion** | generate-system (G0, G1, G2, G8) |
| **Task tool** | generate-system (P3-P6 parallel) |
| **Extended thinking** | generate-system (P1, P2) |
| **Glob scoring** | validate-system |
| **Grep verification** | validate-system |

---

**GENESIS v2.0.0** | Core Knowledge Skill (State-of-Art)
**Auto-loaded when:** generate system, create system, validate system, list systems
**Commands:** 11 | **Tests:** 20 | **Score:** ~98%
