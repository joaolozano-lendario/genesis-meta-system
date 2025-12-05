# Principles Reference

## The 20 Fundamental Principles

### Structural Principles (P1-P10)

#### P1: Parallelism-First
**Definition:** Design systems assuming parallel execution as default.
**Implementation:** Tasks that can run independently MUST be parallel. Dependencies are explicit exceptions.
**Validation:** Check if independent tasks are marked for parallel execution.

#### P2: State-Externalized
**Definition:** All relevant state must exist in files, not in "memory".
**Implementation:** YAML/JSON for structured state, Markdown for documentation.
**Validation:** Check for state files (metadata.yaml, session-state.yaml).

#### P3: Knowledge-as-Files
**Definition:** Knowledge that needs to be "remembered" must exist as readable files.
**Implementation:** Knowledge bases in YAML/Markdown, examples, anti-patterns documented.
**Validation:** Check for knowledge/ directory with domain KB.

#### P4: Checkpoints-Strategic
**Definition:** Insert human validation at points of irreversible or high-impact decisions.
**Implementation:** human_checkpoint: true at critical transitions.
**Validation:** Count checkpoints, verify they're at GO_NO_GO decisions.

#### P5: Modular-Composition
**Definition:** Systems are composed of independent, reusable modules.
**Implementation:** Agents, tasks, templates as separate, composable units.
**Validation:** Each component has single responsibility, no monoliths.

#### P6: Single-Source-of-Truth
**Definition:** Each piece of information has one canonical source; derivatives are generated.
**Implementation:** Source files generate derived files, no duplication.
**Validation:** Check for sync mechanisms, no manual derived files.

#### P7: Progressive-Disclosure
**Definition:** Reveal complexity progressively, not all at once.
**Implementation:** Start with sensible defaults, allow customization when needed.
**Validation:** Check for default values, escalating complexity options.

#### P8: Fail-Fast-Recover-Gracefully
**Definition:** Detect failures early and have clear recovery paths.
**Implementation:** Validation of inputs, checkpoints, rollback capability.
**Validation:** Check for input validation, error handling, recovery procedures.

#### P9: Context-Minimal
**Definition:** Load only the context necessary for the current task.
**Implementation:** Selective loading, lazy loading, no full codebase loads.
**Validation:** Check devLoadAlwaysFiles, IDE-FILE-RESOLUTION patterns.

#### P10: Output-Driven
**Definition:** Start from desired output and work backwards.
**Implementation:** Define output format first, tasks produce specific outputs.
**Validation:** Check that tasks have defined outputs, templates exist.

### Operational Principles (P11-P20)

#### P11: Position-Aware Context
**Definition:** Position critical information at start or end, never middle.
**Implementation:** Critical info in first or last sections of documents.
**Validation:** Check document structure for info placement.

#### P12: Clarify-Before-Execute
**Definition:** Agents request precise specifications before executing ambiguous tasks.
**Implementation:** elicit: true, elicitation-type: guided.
**Validation:** Count tasks with elicit: true vs total tasks.

#### P13: Structured-SOP-Sequences
**Definition:** Codify procedures as prompt sequences with structured outputs.
**Implementation:** Multi-step tasks with defined intermediate outputs.
**Validation:** Check task instructions for structured steps.

#### P14: Scale-Adaptive-Depth
**Definition:** Planning depth proportional to complexity.
**Implementation:** Quick flow for simple, enterprise for complex.
**Validation:** Check depth matches domain complexity assessment.

#### P15: Testable-by-Construction
**Definition:** Requirements in structured format enabling automatic test generation.
**Implementation:** EARS-style requirements, clear success criteria.
**Validation:** Check success-criteria in validation sections.

#### P16: Selective-Loading-by-Role
**Definition:** Each agent loads only context relevant to their role.
**Implementation:** devLoadAlwaysFiles per agent type.
**Validation:** Check agent dependencies are minimal and relevant.

#### P17: Hooks-as-Executable-Checklists
**Definition:** Quality gates run automatically, not depending on human memory.
**Implementation:** Pre-commit hooks, automated validation.
**Validation:** Check for hooks configuration or validation automation.

#### P18: Elicitation-Non-Negotiable
**Definition:** Tasks with elicit: true NEVER skip interaction "for efficiency".
**Implementation:** Blocking on elicit: true tasks until user responds.
**Validation:** No skip_elicitation options in critical tasks.

#### P19: SOP-Depth-Matches-Complexity
**Definition:** SOP depth corresponds to domain complexity.
**Implementation:** COGNITIVE = 6-8 prompts, CREATIVE = 3-4, OPERATIONAL = 1-2.
**Validation:** Compare task complexity to domain type.

#### P20: Verify-Implementation
**Definition:** Always verify documentation reflects actual implementation.
**Implementation:** Validation phase checks doc vs reality.
**Validation:** Run consistency checks between docs and files.

## Meta-Principles (M1-M5)

#### M1: Principles-are-Tools
Principles exist to help, not to constrain blindly. Use judgment when they conflict.

#### M2: Simplicity-is-a-Feature
The simplest solution that solves the problem is generally the best.

#### M3: Feedback-Precedes-Optimization
Don't optimize without real usage data.

#### M4: Documentation-is-Code
Documentation is part of the system, not an add-on.

#### M5: Systems-Evolve
No system is finished; all evolve. Design for change.

## Validation Scoring

For each principle:
- **2 points:** Fully adherent - clear implementation visible
- **1 point:** Partially adherent - some implementation, gaps exist
- **0 points:** Not adherent - missing or violated

**Total possible:** 40 points (20 principles x 2 points)
**Score calculation:** (total_points / 40) * 100
**Threshold:** 90%

## Quick Reference Checklist

### Must Have (Blocking)
- [ ] P2: State in files (session-state.yaml exists)
- [ ] P4: Checkpoints at critical decisions
- [ ] P5: Modular components (no monoliths)
- [ ] P6: Single source of truth
- [ ] P12: Elicitation in decision tasks
- [ ] P18: No skip_elicitation

### Should Have (Warning)
- [ ] P1: Parallel tasks marked
- [ ] P3: Knowledge base exists
- [ ] P7: Defaults provided
- [ ] P9: Minimal context loading
- [ ] P10: Outputs defined

### Nice to Have (Informational)
- [ ] P11: Info positioning
- [ ] P14: Depth matches complexity
- [ ] P17: Automated hooks
