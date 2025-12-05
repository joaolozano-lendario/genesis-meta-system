---
task-id: OP-2.3
name: Engineer Decisions
purpose: Design decision points with explicit trade-offs, clear criteria, and support mechanisms to guide users toward good choices
workflow-mode: sequential
inputs:
  - flow_design: "Output from OP-2.2"
  - instantiated_archetype: "Output from OP-2.1"
  - jtbd_analysis: "Output from OP-1.2"
outputs:
  - decision_engineering:
      decision_catalog: "All decision points with full specifications"
      trade_off_frameworks: "How to present competing values"
      decision_support: "Guidance and defaults for each choice"
      consequence_mapping: "How decisions propagate through system"
validation:
  - Every decision has explicit trade-offs documented
  - Default recommendations provided for common cases
  - Consequences of choices are clear before committing
---

# OP-2.3: Engineer Decisions

## Purpose
Transform decision points from vague "choose something" moments into engineered choice architectures with clear trade-offs, smart defaults, and consequence visibility.

## Philosophy
**"A good decision architecture makes the right choice easy and the wrong choice hard to make accidentally."**

Most systems fail not because of bad features, but because users make poor choices at critical moments. Good decision engineering prevents this.

## Process

### Step 1: Catalog All Decisions
**Action:** Identify every point where user must make a choice.

**Decision types:**

**Configuration Decisions:**
```yaml
type: "Configuration"
when: "Setup or initialization"
examples:
  - "Choose workflow template"
  - "Set notification preferences"
  - "Select integration method"
reversibility: "Usually reversible"
```

**Strategic Decisions:**
```yaml
type: "Strategic"
when: "Major directional choice"
examples:
  - "Fast path vs thorough path"
  - "DIY vs guided setup"
  - "Single vs multi-tenant"
reversibility: "Hard to reverse"
```

**Tactical Decisions:**
```yaml
type: "Tactical"
when: "Within-phase choices"
examples:
  - "Skip optional step"
  - "Add another item"
  - "Use advanced feature"
reversibility: "Easily reversible"
```

**Recovery Decisions:**
```yaml
type: "Recovery"
when: "Error or failure state"
examples:
  - "Retry vs skip"
  - "Manual fix vs auto-recovery"
  - "Rollback vs continue"
reversibility: "Context-dependent"
```

**Output format:**
```yaml
decision_catalog:
  - decision_id: "D1"
    type: "Configuration|Strategic|Tactical|Recovery"
    location: "Where in flow"
    timing: "When decision is required"

    context:
      what_leads_here: "How user arrived at this decision"
      what_user_knows: "Information available at this point"
      what_hangs_in_balance: "Stakes of this decision"

    reversibility:
      can_change_later: true|false
      change_cost: "What it costs to reverse"
      change_window: "How long user has to reconsider"
```

### Step 2: Specify Trade-Off Frameworks
**Action:** For each decision, make trade-offs explicit and visible.

**Trade-off anatomy:**

**Competing Values:**
```yaml
trade_off:
  dimension_1: "First value" (e.g., "Speed")
  dimension_2: "Second value" (e.g., "Thoroughness")
  tension: "Why you can't maximize both"
```

**Option Positioning:**
```yaml
options:
  - option: "Fast Path"
    dimension_1_score: 9  # High speed
    dimension_2_score: 3  # Low thoroughness
    explanation: "Optimized for speed, minimal validation"

  - option: "Balanced Path"
    dimension_1_score: 6  # Medium speed
    dimension_2_score: 6  # Medium thoroughness
    explanation: "Reasonable speed with key validations"

  - option: "Thorough Path"
    dimension_1_score: 3  # Low speed
    dimension_2_score: 9  # High thoroughness
    explanation: "Comprehensive validation, takes longer"
```

**Consequence Mapping:**
```yaml
consequences:
  - option: "Fast Path"
    gains: ["Done in 5 minutes", "Immediate results"]
    losses: ["May miss edge cases", "Might need rework"]
    good_for: "Experienced users, simple scenarios"
    bad_for: "Complex requirements, high-stakes situations"

  - option: "Thorough Path"
    gains: ["Catches issues early", "High confidence"]
    losses: ["Takes 30 minutes", "More upfront effort"]
    good_for: "Complex scenarios, first-time users"
    bad_for: "Time-sensitive tasks, simple cases"
```

**Output format:**
```yaml
trade_off_frameworks:
  - decision_id: "D1"

    dimensions:
      - dimension: "Competing value"
        description: "What this value means"
        measurement: "How to assess this"

    options:
      - option: "Choice name"
        scores: {dimension: value}
        explanation: "What this option optimizes for"

    consequences:
      - option: "Choice name"
        gains: []
        losses: []
        good_for: []
        bad_for: []

    visualization:
      type: "How to show trade-offs visually"
      description: "E.g., slider, matrix, radar chart"
```

### Step 3: Design Decision Support
**Action:** Provide guidance to help users make good choices.

**Support mechanisms:**

**Smart Defaults:**
```yaml
default_recommendation:
  option: "Recommended choice"
  rationale: "Why this is default"
  override_guidance: "When to choose differently"
```

**Decision Criteria:**
```yaml
criteria:
  - question: "Key question to consider"
    if_answer_yes: "Recommendation if yes"
    if_answer_no: "Recommendation if no"
```

**Examples & Analogies:**
```yaml
examples:
  - scenario: "Concrete example"
    best_option: "Which choice fits this scenario"
    why: "Explanation of fit"
```

**Guardrails:**
```yaml
guardrails:
  - condition: "Situation to watch for"
    warning: "What to tell user"
    recommended_action: "How to handle this"
```

**Progressive Disclosure:**
```yaml
disclosure:
  simple_view: "Initial choice presentation"
  detailed_view: "Full trade-off analysis (if requested)"
  expert_mode: "All options and edge cases"
```

**Output format:**
```yaml
decision_support:
  - decision_id: "D1"

    default:
      option: "Recommended choice"
      rationale: "Why this is default"
      confidence: "High|Medium|Low"
      override_guidance: "When to choose differently"

    criteria:
      - question: "Key consideration"
        guidance: "How to evaluate"
        if_then_logic:
          - condition: "If X is true"
            recommendation: "Choose Y"

    examples:
      - scenario: "Concrete situation"
        best_option: "Recommended choice"
        rationale: "Why this fits"

    guardrails:
      - condition: "Red flag situation"
        warning: "What to tell user"
        recommended_action: "What to do"

    progressive_disclosure:
      simple: "Quick choice interface"
      detailed: "Full analysis interface"
      expert: "All options interface"
```

### Step 4: Map Decision Consequences
**Action:** Trace how each decision affects downstream flow and outcomes.

**Consequence types:**

**Immediate Consequences:**
```yaml
immediate:
  - impact: "What changes right away"
    affected_components: "What's affected"
    visibility: "Can user see this immediately?"
```

**Downstream Consequences:**
```yaml
downstream:
  - impact: "What changes later"
    when: "When this impact manifests"
    phases_affected: "Which future phases are affected"
    reversibility: "Can this be undone later?"
```

**Systemic Consequences:**
```yaml
systemic:
  - impact: "Broader system effects"
    scope: "How wide the ripple"
    emergence_timeline: "When user notices this"
```

**Second-Order Consequences:**
```yaml
second_order:
  - impact: "Non-obvious effects"
    cause_chain: "How decision leads to this"
    likelihood: "How likely this is to occur"
```

**Output format:**
```yaml
consequence_mapping:
  - decision_id: "D1"
    option: "Choice made"

    immediate: []
    downstream: []
    systemic: []
    second_order: []

    consequence_visibility:
      visible_now: "What user sees immediately"
      visible_later: "What user sees later"
      hidden: "What user never directly sees"

    decision_propagation:
      enables: "What this choice enables"
      prevents: "What this choice prevents"
      constrains: "What this choice constrains"
```

### Step 5: Design Decision Moments
**Action:** Specify the UX of the decision point itself.

**Decision moment components:**

**Framing:**
```yaml
framing:
  question: "How decision is posed"
  context: "Why this decision matters now"
  stakes: "What hangs in the balance"
```

**Presentation:**
```yaml
presentation:
  format: "How options are displayed"
  emphasis: "Which option is visually prominent"
  information_density: "How much detail to show"
```

**Interaction:**
```yaml
interaction:
  selection_method: "How user chooses"
  confirmation_required: "Does choice need confirmation?"
  preview_available: "Can user preview consequences?"
```

**Feedback:**
```yaml
feedback:
  selection_confirmation: "What happens when option selected"
  next_step_preview: "Show what comes next"
  change_mechanism: "How to change mind"
```

**Output format:**
```yaml
decision_moments:
  - decision_id: "D1"

    framing:
      question: ""
      context: ""
      stakes: ""

    presentation:
      format: "Radio buttons|Cards|Slider|Matrix"
      emphasis: "Which option is default/prominent"
      information_density: "Minimal|Moderate|Comprehensive"

    interaction:
      selection_method: ""
      confirmation_required: true|false
      preview_available: true|false

    feedback:
      selection_confirmation: ""
      next_step_preview: ""
      change_mechanism: ""
```

## Human Checkpoint
**When:** After decision engineering, before heuristics injection

**Present to user:**
```
I've engineered [N] decision points in your system.

Here's a critical one: [Decision ID]

SITUATION: [context]
STAKES: [what matters]

OPTIONS:
1. [Option A]: [trade-offs]
   → Good for: [scenarios]
   → Bad for: [scenarios]

2. [Option B]: [trade-offs]
   → Good for: [scenarios]
   → Bad for: [scenarios]

DEFAULT RECOMMENDATION: [option]
RATIONALE: [why]

CONSEQUENCES:
- Choose [A] → [what happens]
- Choose [B] → [what happens]

Does this decision framing make sense?
Are there other options I should include?
Is the default recommendation right?
```

## Output Template
```yaml
decision_engineering:
  decision_catalog: []

  trade_off_frameworks: []

  decision_support: []

  consequence_mapping: []

  decision_moments: []

  decision_metrics:
    total_decisions: 0
    strategic_decisions: 0
    tactical_decisions: 0
    avg_options_per_decision: 0
    decisions_with_defaults: 0

  metadata:
    engineered_at: "ISO timestamp"
    complexity_assessment: "Simple|Moderate|Complex"
```

## Success Criteria
- **Clarity:** Every decision has explicit trade-offs
- **Support:** Smart defaults for common cases
- **Transparency:** Consequences visible before committing
- **Appropriateness:** Decision complexity matches stakes
- **Recoverability:** Mistakes can be corrected

## Common Pitfalls
- ❌ Hiding trade-offs to make choice "easier"
- ❌ Too many options (paradox of choice)
- ❌ No default recommendation (user paralysis)
- ❌ Consequences hidden until after choice made
- ❌ Irreversible decisions without clear warnings

## Next Task
→ OP-2.4: Inject Heuristics
