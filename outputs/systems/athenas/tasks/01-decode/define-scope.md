---
task-id: OP-1.4
name: Define Scope
purpose: Establish brutal boundaries - what's IN scope and what's ruthlessly OUT - to prevent scope creep and maintain system coherence
workflow-mode: sequential
inputs:
  - parsed_brief: "Output from OP-1.1"
  - jtbd_analysis: "Output from OP-1.2"
  - archetype_selection: "Output from OP-1.3"
outputs:
  - scope_definition:
      in_scope: "Explicit inclusions with rationale"
      out_scope: "Explicit exclusions with rationale"
      boundary_rules: "Decision criteria for edge cases"
      deferred: "Valuable but not now - future roadmap"
validation:
  - Out-scope list is longer than in-scope (brutal exclusion)
  - Boundary rules prevent future scope creep
  - Deferred items captured for future consideration
---

# OP-1.4: Define Scope

## Purpose
Establish unambiguous boundaries that protect system coherence and prevent the slow drift toward bloated, incoherent solutions. Brutal exclusion is a feature, not a bug.

## Philosophy
**"Perfection is achieved not when there is nothing more to add, but when there is nothing left to take away."** - Antoine de Saint-Exupéry

A system's power comes from what it refuses to do as much as what it does.

## Process

### Step 1: Define In-Scope (Minimal Viable Boundary)
**Action:** List only what is absolutely necessary to accomplish the identified job.

**Inclusion criteria:**
- ✅ Directly enables the job to be done
- ✅ Addresses a documented constraint
- ✅ Solves a validated pain point
- ✅ Fits within selected archetype physics

**Output format:**
```yaml
in_scope:
  core_capabilities:
    - capability: "What the system must do"
      rationale: "Why this is non-negotiable"
      job_link: "Which aspect of JTBD this serves"

  supported_scenarios:
    - scenario: "Specific use case included"
      rationale: "Why this scenario matters"
      frequency: "How often this occurs"

  required_features:
    - feature: "Specific functionality"
      rationale: "Why this is in scope"
      archetype_alignment: "How this fits the pattern"
```

**Heuristic:** If removing it breaks the job, it's in scope. If removing it just makes it "less nice," it's out.

### Step 2: Define Out-Scope (Brutal Exclusion)
**Action:** Explicitly list what the system will NOT do, even if valuable.

**Exclusion criteria:**
- ❌ Doesn't directly serve the identified job
- ❌ Serves a different job or audience
- ❌ Adds complexity without proportional value
- ❌ Conflicts with archetype physics
- ❌ Violates stated constraints

**Output format:**
```yaml
out_scope:
  excluded_capabilities:
    - capability: "What the system will NOT do"
      rationale: "Why this is excluded"
      temptation: "Why someone might want this"
      consequence_if_included: "What breaks if we include this"

  excluded_scenarios:
    - scenario: "Use case explicitly not supported"
      rationale: "Why this scenario is out"
      alternative: "What user should use instead"

  excluded_features:
    - feature: "Functionality we refuse to add"
      rationale: "Why this is out of bounds"
      scope_creep_risk: "How this could sneak in later"
```

**Rule:** The out-scope list should be LONGER than the in-scope list.

### Step 3: Establish Boundary Rules
**Action:** Create decision criteria for evaluating edge cases and future requests.

**Purpose:** Prevent "just one more thing" syndrome by having clear rules.

**Rule categories:**
1. **Archetype Alignment:** Does this fit the pattern physics?
2. **Job Centrality:** Does this directly serve the core job?
3. **Complexity Cost:** Is the value > complexity added?
4. **Constraint Respect:** Does this violate any stated constraints?

**Output format:**
```yaml
boundary_rules:
  - rule: "Decision criterion"
    test: "Question to ask when evaluating inclusion"
    examples:
      in: "Example that passes the test"
      out: "Example that fails the test"
```

**Example boundary rule:**
```yaml
rule: "Archetype Alignment"
test: "Does this feature require fundamentally different physics than our chosen archetype?"
examples:
  in: "Adding a validation step to our SEQUENCER (still linear)"
  out: "Adding conditional branching to our SEQUENCER (now it's a DIAGNOSTIC)"
```

### Step 4: Capture Deferred Items
**Action:** Document valuable ideas that are out of scope NOW but may be in scope later.

**Purpose:** Acknowledge good ideas without letting them derail current focus.

**Categories:**
- **Version 2.0:** Valuable extensions after core proves out
- **Different Job:** Serves a related but distinct job
- **Different Audience:** Valuable for different user segment
- **Different Context:** Relevant under different constraints

**Output format:**
```yaml
deferred:
  - item: "Capability or feature"
    rationale: "Why this is valuable"
    why_not_now: "Why this is out of current scope"
    conditions_for_inclusion: "What would need to be true to include this"
    revisit_trigger: "When to reconsider this"
```

### Step 5: Test Scope with Scenarios
**Action:** Run realistic scenarios through the scope definition to validate boundaries.

**Test scenarios:**
1. **Happy path:** Core use case should be clearly in scope
2. **Edge case:** Ambiguous scenario tests boundary rules
3. **Feature request:** "Can we also..." tests exclusion discipline
4. **Future expansion:** V2 idea tests deferred criteria

**Validation questions:**
- Does in-scope cover the core job completely?
- Does out-scope protect against known temptations?
- Do boundary rules resolve ambiguous cases?
- Are deferred items truly separable from core?

## Human Checkpoint
**When:** After scope definition, before architecture begins

**Present to user:**
```
I've defined the scope boundaries for your system:

IN SCOPE (Core):
- [List core capabilities]

OUT OF SCOPE (Explicit exclusions):
- [List exclusions with rationale]

BOUNDARY RULES:
- [List decision criteria]

DEFERRED (Not now, but maybe later):
- [List deferred items]

BRUTAL TRUTH: This system will NOT do [key exclusion].
This is intentional to preserve [core value].

Are you comfortable with these boundaries?
What exclusions make you nervous? (That's where we need to hold the line.)
```

**Elicit:** User acceptance of exclusions, especially uncomfortable ones

## Output Template
```yaml
scope_definition:
  in_scope:
    core_capabilities:
      - capability: ""
        rationale: ""
        job_link: ""

    supported_scenarios:
      - scenario: ""
        rationale: ""
        frequency: ""

    required_features:
      - feature: ""
        rationale: ""
        archetype_alignment: ""

  out_scope:
    excluded_capabilities:
      - capability: ""
        rationale: ""
        temptation: ""
        consequence_if_included: ""

    excluded_scenarios:
      - scenario: ""
        rationale: ""
        alternative: ""

    excluded_features:
      - feature: ""
        rationale: ""
        scope_creep_risk: ""

  boundary_rules:
    - rule: ""
      test: ""
      examples:
        in: ""
        out: ""

  deferred:
    - item: ""
      rationale: ""
      why_not_now: ""
      conditions_for_inclusion: ""
      revisit_trigger: ""

  scope_metrics:
    in_scope_count: 0
    out_scope_count: 0
    ratio: "out/in (should be > 1.0)"

  metadata:
    scope_defined_at: "ISO timestamp"
    next_review_date: "When to revisit boundaries"
```

## Success Criteria
- **Brutality:** Out-scope list exceeds in-scope list
- **Clarity:** No ambiguity about what's included/excluded
- **Discipline:** Boundary rules prevent future scope creep
- **Completeness:** All known temptations explicitly addressed
- **Discomfort:** User feels slight anxiety about exclusions (means we're being honest)

## Common Pitfalls
- ❌ Vague exclusions like "we won't do everything"
- ❌ Out-scope list is shorter than in-scope (not brutal enough)
- ❌ No boundary rules for evaluating future requests
- ❌ Deferred items are actually just in-scope disguised
- ❌ Avoiding uncomfortable exclusions to keep user happy

## Heuristics for Brutal Exclusion
1. **"If it's not HELL YES, it's NO"** - Only include essentials
2. **"Remove until it breaks"** - Start minimal, add only if proven necessary
3. **"Different job = different system"** - Don't build frankenstein
4. **"Version 1 should embarrass you"** - If you're not slightly ashamed, you over-built

## Next Phase
→ OP-2: Arquitetura (Architecture)
→ OP-2.1: Instantiate Archetype
