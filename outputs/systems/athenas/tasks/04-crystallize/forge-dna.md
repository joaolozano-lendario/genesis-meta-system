---
task-id: OP-4.3
name: Forge DNA
purpose: Forge the system's DNA - the principles, values, and trade-offs that justify every design decision and guide future evolution
workflow-mode: sequential
inputs:
  - All system outputs: "From OP-1 through OP-4.2"
  - jtbd_analysis: "Output from OP-1.2"
  - impact_analysis: "Output from OP-3.2"
outputs:
  - system_dna:
      core_principles: "The 3-5 principles that govern design"
      design_trade_offs: "What was optimized for vs against"
      value_hierarchy: "Which values win in conflicts"
      evolution_rules: "How to maintain DNA while adapting"
validation:
  - Principles are specific, not generic
  - Trade-offs are explicit with rationale
  - Value hierarchy resolves real conflicts
  - DNA can guide future decisions without creator
---

# OP-4.3: Forge DNA

## Purpose
Crystallize the system's DNA—the core principles, values, and trade-offs that explain every design decision and guide future evolution. This is how the system maintains coherence even when the creator is gone.

## Philosophy
**"A system without clear DNA mutates into incoherence."**

Every system embeds values and makes trade-offs. Make them explicit or watch them drift with every "small" change.

## DNA Components

### Core Principles
**The 3-5 non-negotiable rules that govern design**
- Must be specific, not generic platitudes
- Must have been applied consistently throughout design
- Must guide future decisions

### Design Trade-Offs
**What the system optimizes FOR and AGAINST**
- Explicit choices: "We chose X over Y because..."
- Constraints honored: "We accepted limitation Z to preserve value W"

### Value Hierarchy
**Which values win when they conflict**
- Conflict resolution rules: "When X and Y conflict, X wins because..."
- Boundary cases: "The one scenario where we'd violate principle X is..."

### Evolution Rules
**How to adapt while preserving DNA**
- What can change without breaking coherence
- What cannot change without fundamental redesign
- How to test if change preserves DNA

## Process

### Step 1: Extract Core Principles
**Action:** Identify the 3-5 principles that governed all design decisions.

**Principle extraction method:**

**Review Design Decisions:**
```yaml
method:
  - "List 10-15 major design decisions made"
  - "For each, ask: What principle guided this?"
  - "Group similar principles"
  - "Identify 3-5 that appear most frequently"

example_decisions:
  - "We chose explicit scope exclusions over vague boundaries"
  - "We added stress tests rather than assuming stability"
  - "We designed adaptations rather than special cases"
  - "We created heuristics rather than full decision trees"
```

**Pattern Recognition:**
```yaml
question: "What did we consistently choose across all phases?"
examples:
  - "Explicit over implicit"
  - "Concrete over abstract"
  - "Tested over assumed"
  - "Modes over exceptions"
```

**Principle Quality Criteria:**
```yaml
specific: "Is this specific to our approach, or could apply to anything?"
applied: "Did we actually follow this, or just wish we had?"
actionable: "Can future decisions be guided by this?"
falsifiable: "Could we violate this, or is it unfalsifiable?"
```

**Core principles template:**
```yaml
principle:
  name: "Short, memorable name"
  statement: "Clear articulation of principle"
  rationale: "Why this principle matters"
  application: "How this principle was applied"
  future_guidance: "How this guides future decisions"
  anti_pattern: "What violates this principle"
```

**Example:**
```yaml
principle:
  name: "Brutal Exclusion"
  statement: "A system's power comes from what it refuses to do as much as what it does"
  rationale: "Scope creep is the #1 killer of system coherence. Explicit exclusion prevents slow drift."
  application: "We made out-scope list longer than in-scope list. We documented anti-patterns explicitly."
  future_guidance: "When tempted to add feature, check: Does this serve the core job? If not, exclude brutally."
  anti_pattern: "Adding 'just one more thing' without checking against scope boundaries"
```

**Output format:**
```yaml
core_principles:
  - principle_id: "P1"
    name: ""
    statement: ""
    rationale: ""
    application: "How this was applied in design"
    future_guidance: "How this guides future decisions"
    anti_pattern: "What violates this"

    examples:
      - decision: "Specific design decision made"
        how_principle_applied: "How principle guided this"
```

### Step 2: Document Design Trade-Offs
**Action:** Make explicit what was optimized for and what was sacrificed.

**Trade-off identification:**

**Competing Values:**
```yaml
trade_off:
  dimension: "What was being traded off"
  optimized_for: "What we prioritized"
  sacrificed: "What we accepted as cost"
  rationale: "Why this trade-off makes sense"

example:
  dimension: "Speed vs Thoroughness"
  optimized_for: "Fast iteration and action bias"
  sacrificed: "Exhaustive analysis and perfect information"
  rationale: "Our users have time pressure and need to move fast. Better to iterate than analyze-to-paralysis."
```

**Common trade-off dimensions:**
```yaml
dimensions:
  - "Speed vs Thoroughness"
  - "Flexibility vs Efficiency"
  - "Guidance vs Autonomy"
  - "Simplicity vs Power"
  - "Accessibility vs Depth"
  - "Standardization vs Customization"
```

**Trade-off documentation:**
```yaml
trade_off:
  dimension: "What's being traded off"

  choice:
    optimized_for: "What we chose"
    score: "How much we optimized (e.g., 80/20 split)"

  sacrifice:
    what_given_up: "What we accepted as cost"
    score: "How much we gave up (e.g., 20/80 split)"

  rationale:
    job_alignment: "How this trade-off serves the job"
    user_context: "What about users made this right choice"
    constraints: "What constraints forced this trade-off"

  boundary_cases:
    - case: "Scenario where this trade-off is questioned"
      response: "Why we hold the line here"

  what_if_reversed:
    scenario: "What if we optimized the other way?"
    consequence: "What would break or suffer?"
```

**Example:**
```yaml
trade_off:
  dimension: "Guidance vs Autonomy"

  choice:
    optimized_for: "Guidance (especially for novices)"
    score: "70/30 toward guidance"

  sacrifice:
    what_given_up: "Expert users have more friction"
    score: "Experts get less autonomy"

  rationale:
    job_alignment: "Most users are first-timers needing structure"
    user_context: "Experts can work around guidance; novices can't create it"
    constraints: "Better to serve 80% (novices) well than 20% (experts) perfectly"

  boundary_cases:
    - case: "Expert user complains about hand-holding"
      response: "We provide Expert Mode that reduces guidance, but default is Novice Mode"

  what_if_reversed:
    scenario: "If we optimized for expert autonomy"
    consequence: "Novices would be lost, adoption would crater"
```

**Output format:**
```yaml
design_trade_offs:
  - trade_off_id: "T1"
    dimension: ""
    choice: {}
    sacrifice: {}
    rationale: {}
    boundary_cases: []
    what_if_reversed: {}
```

### Step 3: Establish Value Hierarchy
**Action:** Define which values win when they conflict.

**Value conflict scenarios:**

**Identify Conflicting Values:**
```yaml
method:
  - "List values embedded in system (e.g., clarity, efficiency, thoroughness)"
  - "Identify pairs that can conflict"
  - "Document resolution rule for each conflict"

example_conflicts:
  - "Clarity vs Brevity: When we can't have both"
  - "User control vs Smart defaults: When system should decide vs user"
  - "Completeness vs Speed: When we can't be both thorough and fast"
```

**Resolution Rules:**
```yaml
conflict: "Value A vs Value B"
resolution: "Which wins and under what conditions"
rationale: "Why this resolution serves the job"

example:
  conflict: "Clarity vs Brevity"
  resolution: "Clarity wins. If we can't be both clear AND brief, we choose clear."
  rationale: "A confused user can't execute. A slightly verbose but clear instruction is better than a terse but ambiguous one."

  exception: "In the Quick Guide, brevity wins because scanning speed matters more."
```

**Value hierarchy template:**
```yaml
value_hierarchy:
  - conflict: "Value A vs Value B"

    default_winner: "Which value typically wins"
    default_rationale: "Why this is default"

    exceptions:
      - condition: "When the other value wins instead"
        rationale: "Why exception makes sense"

    test_case: "Example decision that applies this rule"
```

**Example:**
```yaml
value_hierarchy:
  - conflict: "User Control vs Smart Defaults"

    default_winner: "Smart Defaults"
    default_rationale: "Most users don't have enough context to make good choices early. Smart defaults prevent common mistakes."

    exceptions:
      - condition: "User is in Expert Mode"
        rationale: "Experts know what they're doing, let them override"

      - condition: "High-stakes, irreversible decision"
        rationale: "Better to force user to think explicitly than auto-decide"

    test_case: "Archetype selection: We recommend a default based on problem physics, but user must explicitly confirm (high stakes) or can override (expert mode)."
```

**Output format:**
```yaml
value_hierarchy:
  - conflict: ""
    default_winner: ""
    default_rationale: ""
    exceptions: []
    test_case: ""

  hierarchy_map:
    description: "Overall value priority order"
    order:
      - rank: 1
        value: "Highest priority value"
        never_compromise_for: []
      - rank: 2
        value: "Second priority"
        willing_to_compromise_for: ["rank 1 values"]
```

### Step 4: Define Evolution Rules
**Action:** Specify how to adapt system while preserving DNA.

**Evolution categories:**

**Can Change (Surface):**
```yaml
what: "Elements that can change without breaking DNA"
examples:
  - "Naming and terminology"
  - "Examples and analogies"
  - "Number of heuristics"
  - "Visual formatting"
  - "Mode options (add new modes)"

constraints: "Changes must still serve core principles"
test: "Does this change violate any core principle? No → safe to change"
```

**Can Change with Care (Structure):**
```yaml
what: "Elements that can change but require checking DNA alignment"
examples:
  - "Adding new archetypes"
  - "Changing phase sequence"
  - "Adding new stress tests"
  - "Changing decision points"

constraints: "Changes must preserve archetype physics and value hierarchy"
test: "Does this change serve the job better without violating trade-offs? Yes → proceed carefully"
```

**Cannot Change (DNA):**
```yaml
what: "Elements that are fundamental to system identity"
examples:
  - "Core principles"
  - "Archetype physics"
  - "Job-centrality"
  - "Stress testing requirement"

constraints: "Changing these means you're creating a different system"
test: "Would this change make this no longer ATHENAS? Yes → don't change, fork instead"
```

**Evolution test framework:**
```yaml
proposed_change:
  description: "What someone wants to change"

  dna_check:
    - test: "Does this violate a core principle?"
      answer: "Yes|No"
      if_yes: "Reject or explain why principle should change"

    - test: "Does this shift a trade-off balance?"
      answer: "Yes|No"
      if_yes: "Is this shift justified by changing user context?"

    - test: "Does this create value conflict we haven't resolved?"
      answer: "Yes|No"
      if_yes: "Add resolution rule to value hierarchy first"

    - test: "Does this maintain archetype physics?"
      answer: "Yes|No"
      if_yes: "Reject or fork into new system"

  verdict: "Accept|Accept with modifications|Reject|Fork"
  rationale: "Why this verdict preserves or evolves DNA appropriately"
```

**Output format:**
```yaml
evolution_rules:
  can_change:
    - element: "What can change"
      constraints: "Rules for changing safely"
      test: "How to verify change is safe"

  change_with_care:
    - element: "What can change but needs checking"
      constraints: "Rules for changing carefully"
      test: "How to verify DNA alignment"

  cannot_change:
    - element: "What defines system identity"
      rationale: "Why this is fundamental"
      alternative: "What to do if you need to change this"

  evolution_test_framework: {}
```

### Step 5: Test DNA Coherence
**Action:** Validate that DNA is complete and coherent.

**Coherence tests:**

**Principle Application Test:**
```yaml
test: "Can every major design decision be explained by a principle?"
method:
  - "List 10 major decisions"
  - "For each, identify which principle guided it"
  - "If any decision can't be explained, either add principle or reconsider decision"

success: "All decisions map to principles"
```

**Trade-Off Consistency Test:**
```yaml
test: "Are trade-offs applied consistently?"
method:
  - "Find 5 places where trade-off dimension appears"
  - "Check: Did we make same trade-off choice each time?"
  - "If inconsistent, either fix or explain why context differs"

success: "Trade-offs are consistent or context-justified exceptions exist"
```

**Value Hierarchy Completeness Test:**
```yaml
test: "Does hierarchy resolve all realistic conflicts?"
method:
  - "Imagine 5 realistic value conflict scenarios"
  - "Check: Does hierarchy give clear answer?"
  - "If unclear, add resolution rule"

success: "All realistic conflicts have resolution rules"
```

**Evolution Rules Coverage Test:**
```yaml
test: "Can evolution rules handle realistic change requests?"
method:
  - "Imagine 5 realistic change requests"
  - "Apply evolution test framework"
  - "Check: Does framework give clear verdict?"

success: "All change requests get clear verdict (accept/modify/reject/fork)"
```

**Output format:**
```yaml
dna_coherence_tests:
  - test_name: "Test name"
    test_description: "What's being tested"
    test_results:
      - scenario: "Test scenario"
        outcome: "Pass|Fail"
        issue_if_fail: "What's wrong"
        resolution: "How to fix"

  overall_coherence: "Pass|Fail"
  issues_to_resolve: []
```

## Human Checkpoint
**When:** After DNA forging, before final formatting

**Present to user:**
```
I've forged the system DNA. Here's what defines this system:

CORE PRINCIPLES:
1. [Principle 1]: [statement]
2. [Principle 2]: [statement]
3. [Principle 3]: [statement]

DESIGN TRADE-OFFS:
- We optimized for [X] over [Y] because [rationale]
- We accepted [sacrifice] to preserve [value]

VALUE HIERARCHY (when conflicts arise):
- [Value A] beats [Value B] because [rationale]
- Exception: When [condition], [Value B] wins instead

EVOLUTION RULES:
- Can freely change: [examples]
- Can change with care: [examples]
- Cannot change: [core DNA]

DNA TEST:
I can explain every major decision using these principles.
I can resolve any value conflict using this hierarchy.
I can evaluate any future change using evolution rules.

Does this DNA capture the essence of the system?
Are there principles we followed but I didn't capture?
```

## Output Template
```yaml
system_dna:
  core_principles: []

  design_trade_offs: []

  value_hierarchy: []

  evolution_rules: {}

  dna_coherence_tests: {}

  dna_summary:
    essence: "One paragraph capturing system's essential nature"
    non_negotiables: "The 3 things that can never change"
    identity_statement: "This system is fundamentally about [X]"

  metadata:
    forged_at: "ISO timestamp"
    dna_stability: "Stable|Evolving"
```

## Success Criteria
- **Specificity:** Principles are specific, not generic
- **Completeness:** All major decisions explainable by DNA
- **Actionability:** DNA guides future decisions without creator
- **Coherence:** No contradictions or unresolved conflicts
- **Tested:** DNA validated against realistic scenarios

## Common Pitfalls
- ❌ Generic principles that could apply to anything
- ❌ Trade-offs stated but not actually honored in design
- ❌ Value hierarchy that doesn't resolve real conflicts
- ❌ Evolution rules so loose they permit DNA drift
- ❌ DNA documented but not actually tested

## Next Task
→ OP-4.4: Apply Formatting
