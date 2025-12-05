---
task-id: OP-2.4
name: Inject Heuristics
purpose: Inject practical heuristics, shortcuts, and rules of thumb that accelerate execution without sacrificing quality
workflow-mode: sequential
inputs:
  - flow_design: "Output from OP-2.2"
  - decision_engineering: "Output from OP-2.3"
  - instantiated_archetype: "Output from OP-2.1"
outputs:
  - heuristic_catalog:
      operational_heuristics: "Rules of thumb for execution"
      quality_heuristics: "Fast quality checks"
      decision_heuristics: "Shortcuts for common choices"
      recovery_heuristics: "What to do when stuck"
validation:
  - Each heuristic has clear trigger condition
  - Heuristics reduce cognitive load without hiding complexity
  - Edge cases where heuristic breaks are documented
---

# OP-2.4: Inject Heuristics

## Purpose
Inject practical heuristics that give users fast, good-enough rules of thumb for execution, decisions, and recovery—without requiring deep expertise.

## Philosophy
**"Heuristics are the difference between a manual that teaches and a manual that tells."**

Perfect decisions require perfect information. Good-enough decisions require good heuristics. Users don't have time to become experts—give them the shortcuts experts use.

## Heuristic Design Principles

### Principle 1: Fast and Frugal
**Good heuristic:** "If X, then Y" (simple rule)
**Bad heuristic:** "Consider A, B, C, D, then weigh E against F..." (decision tree)

### Principle 2: Legible Triggers
**Good trigger:** "When you see this specific symptom"
**Bad trigger:** "When conditions are appropriate"

### Principle 3: Bounded Applicability
**Good heuristic:** States when it applies AND when it breaks
**Bad heuristic:** Pretends to work everywhere

### Principle 4: Actionable Guidance
**Good heuristic:** Tells you what to DO
**Bad heuristic:** Tells you what to THINK ABOUT

## Process

### Step 1: Identify Heuristic Opportunities
**Action:** Find moments where users need fast guidance.

**Opportunity patterns:**

**Complexity Points:**
```yaml
situation: "Too many variables to consider"
heuristic_need: "Fast simplification rule"
example: "Which of 20 settings to configure first?"
```

**Frequent Decisions:**
```yaml
situation: "Recurring choice that slows users down"
heuristic_need: "Default rule for common case"
example: "Should I use template A or B?"
```

**Uncertainty Moments:**
```yaml
situation: "User doesn't know if they're doing it right"
heuristic_need: "Quick quality check"
example: "Is this enough detail or too much?"
```

**Stuck States:**
```yaml
situation: "User is blocked and doesn't know next move"
heuristic_need: "Recovery shortcut"
example: "I'm not getting the expected result, what now?"
```

**Output format:**
```yaml
heuristic_opportunities:
  - location: "Where in flow"
    situation: "What causes need for heuristic"
    current_friction: "What slows user down now"
    heuristic_type: "Operational|Quality|Decision|Recovery"
    value_if_solved: "What improves with heuristic"
```

### Step 2: Design Operational Heuristics
**Action:** Create rules of thumb for executing steps efficiently.

**Operational heuristic template:**
```yaml
heuristic:
  name: "Memorable name"
  trigger: "When to use this"
  rule: "Simple if-then statement"
  rationale: "Why this works"
  breaks_when: "When this doesn't apply"
```

**Example (SEQUENCER - Onboarding):**
```yaml
heuristic:
  name: "The 5-Minute First Pass"
  trigger: "When starting a multi-step setup"
  rule: "Do the fastest version of each step first, then return to add detail"
  rationale: "Establishes working baseline, reduces feeling of being stuck"
  breaks_when: "Steps have hard dependencies (can't skip ahead)"
```

**Example (DIAGNOSTIC - Troubleshooting):**
```yaml
heuristic:
  name: "Changed Last, Check First"
  trigger: "When something breaks after a change"
  rule: "Undo the most recent change first before deep investigation"
  rationale: "Most problems are caused by recent changes"
  breaks_when: "Problem existed before recent change"
```

**Output format:**
```yaml
operational_heuristics:
  - heuristic_id: "H-OP-1"
    name: ""
    trigger: ""
    rule: ""
    rationale: ""
    breaks_when: ""
    example_application: "Concrete example of using this"
```

### Step 3: Design Quality Heuristics
**Action:** Create fast checks for "good enough" quality.

**Quality heuristic template:**
```yaml
heuristic:
  name: "Memorable name"
  trigger: "When to apply this check"
  check: "Observable criterion"
  pass_threshold: "What indicates good enough"
  fail_action: "What to do if check fails"
```

**Example (FRAMEWORK - Strategic Planning):**
```yaml
heuristic:
  name: "The Explain-to-Stranger Test"
  trigger: "Before finalizing a strategic choice"
  check: "Can you explain it to someone unfamiliar in 2 minutes?"
  pass_threshold: "They understand and see the logic"
  fail_action: "Simplify until you can explain it clearly"
```

**Example (COMPILER - Report Generation):**
```yaml
heuristic:
  name: "The 3-Section Rule"
  trigger: "When structuring any document"
  check: "Does it have: (1) What, (2) Why, (3) So What?"
  pass_threshold: "All three present and clear"
  fail_action: "Add missing section(s)"
```

**Output format:**
```yaml
quality_heuristics:
  - heuristic_id: "H-Q-1"
    name: ""
    trigger: ""
    check: ""
    pass_threshold: ""
    fail_action: ""
    false_positive: "When check says OK but isn't"
    false_negative: "When check says not OK but is"
```

### Step 4: Design Decision Heuristics
**Action:** Create shortcuts for common decisions.

**Decision heuristic template:**
```yaml
heuristic:
  name: "Memorable name"
  applies_to: "Which decision"
  rule: "Fast decision rule"
  confidence: "How reliable this is"
  override_when: "When to ignore this rule"
```

**Example (SEQUENCER - Onboarding):**
```yaml
heuristic:
  name: "The Default Path First"
  applies_to: "Customization decisions during setup"
  rule: "Use defaults on first run, customize on second run"
  confidence: "High - works for 80% of users"
  override_when: "User has specific requirements they already know"
```

**Example (OPTIMIZER - Performance Tuning):**
```yaml
heuristic:
  name: "Measure Before Optimize"
  applies_to: "What to optimize first"
  rule: "Profile to find bottleneck, don't guess"
  confidence: "Very high - guessing is usually wrong"
  override_when: "Obvious bottleneck visible to naked eye"
```

**Output format:**
```yaml
decision_heuristics:
  - heuristic_id: "H-D-1"
    name: ""
    applies_to: "Decision ID from OP-2.3"
    rule: ""
    confidence: "High|Medium|Low"
    override_when: ""
    common_mistake: "What people do instead"
```

### Step 5: Design Recovery Heuristics
**Action:** Create shortcuts for getting unstuck.

**Recovery heuristic template:**
```yaml
heuristic:
  name: "Memorable name"
  symptom: "How user knows they're stuck"
  diagnosis: "What's likely wrong"
  action: "What to try first"
  escalation: "What to try if that doesn't work"
```

**Example (DIAGNOSTIC - Troubleshooting):**
```yaml
heuristic:
  name: "The Isolation Protocol"
  symptom: "Can't figure out which component is failing"
  diagnosis: "Too many variables at once"
  action: "Test components individually, simplest to most complex"
  escalation: "If all components work individually, test interactions"
```

**Example (FRAMEWORK - Design System):**
```yaml
heuristic:
  name: "The Constraint Ladder"
  symptom: "Too many options, feeling paralyzed"
  diagnosis: "Need tighter constraints"
  action: "Add one constraint at a time until options narrow"
  escalation: "If still stuck, pick randomly and iterate"
```

**Output format:**
```yaml
recovery_heuristics:
  - heuristic_id: "H-R-1"
    name: ""
    symptom: ""
    diagnosis: ""
    action: ""
    escalation: ""
    prevention: "How to avoid getting stuck here"
```

### Step 6: Package Heuristics for Delivery
**Action:** Design how heuristics are surfaced to users.

**Delivery mechanisms:**

**Inline Hints:**
```yaml
delivery: "Contextual tooltip or hint"
timing: "Just-in-time when user reaches relevant step"
example: "💡 Pro tip: Most users choose option A here"
```

**Reference Cards:**
```yaml
delivery: "Separate quick-reference guide"
timing: "Available throughout, user accesses when needed"
example: "Troubleshooting Cheat Sheet with common heuristics"
```

**Progressive Disclosure:**
```yaml
delivery: "Basic rule shown, detailed rationale available on click"
timing: "Always available but not intrusive"
example: "Use defaults first → [Why? When does this break?]"
```

**Adaptive Suggestions:**
```yaml
delivery: "System suggests relevant heuristic based on behavior"
timing: "When system detects stuck state or suboptimal pattern"
example: "You seem stuck. Try this: [heuristic]"
```

**Output format:**
```yaml
heuristic_delivery:
  - heuristic_id: "Reference to heuristic"
    delivery_mechanism: "Inline|Reference|Progressive|Adaptive"
    trigger_condition: "When to surface this"
    presentation:
      format: "How it's shown"
      prominence: "How visible it is"
      dismissible: "Can user hide it?"
    metadata:
      usage_tracking: "How to measure if heuristic is used"
      effectiveness_signal: "How to know if it helped"
```

## Human Checkpoint
**When:** After heuristic injection, before stress testing

**Present to user:**
```
I've created [N] heuristics to accelerate execution:

OPERATIONAL HEURISTICS (Fast execution):
- [Heuristic 1]: [rule]
- [Heuristic 2]: [rule]

QUALITY HEURISTICS (Fast checks):
- [Heuristic 1]: [check]
- [Heuristic 2]: [check]

DECISION HEURISTICS (Fast choices):
- [Heuristic 1]: [rule]
- [Heuristic 2]: [rule]

RECOVERY HEURISTICS (Getting unstuck):
- [Heuristic 1]: [action]
- [Heuristic 2]: [action]

EXAMPLE: Here's how a user would apply [specific heuristic] in [scenario]...

Do these heuristics match how experts in your domain think?
Are there important shortcuts I'm missing?
```

## Output Template
```yaml
heuristic_catalog:
  operational_heuristics: []

  quality_heuristics: []

  decision_heuristics: []

  recovery_heuristics: []

  heuristic_delivery: []

  heuristic_metrics:
    total_heuristics: 0
    coverage:
      steps_with_heuristics: 0
      decisions_with_heuristics: 0
      recovery_points_with_heuristics: 0

  metadata:
    heuristic_density: "Heuristics per step"
    cognitive_load_reduction: "Estimated % reduction"
```

## Success Criteria
- **Simplicity:** Each heuristic is a simple rule, not a decision tree
- **Actionability:** Each heuristic tells user what to DO
- **Boundaries:** Each heuristic states when it breaks
- **Coverage:** All common friction points have heuristics
- **Naturalness:** Heuristics match how experts think

## Common Pitfalls
- ❌ Heuristics that require expertise to apply
- ❌ Vague rules like "consider the context"
- ❌ Not stating when heuristic breaks
- ❌ Too many heuristics (cognitive overload)
- ❌ Heuristics that contradict each other

## Examples by Archetype

### SEQUENCER Heuristics
- "Complete the happy path first, handle edge cases second"
- "If a step takes >5 min, you're overthinking it"
- "Undo the last step if stuck, don't skip ahead"

### FRAMEWORK Heuristics
- "When in doubt, add constraints rather than options"
- "If you can't explain your choice in one sentence, simplify"
- "Pick fast, iterate fast; don't optimize the first draft"

### DIAGNOSTIC Heuristics
- "Changed last, check first"
- "If symptom intermittent, look for race conditions or state issues"
- "Most problems have simple causes; try simple fixes first"

## Next Phase
→ OP-3: Forjamento (Forge)
→ OP-3.1: Run Stress Tests
