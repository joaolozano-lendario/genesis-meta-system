---
task-id: OP-3.3
name: Design Adaptations
purpose: Design adaptations for common variations - time pressure, data scarcity, uncertainty, expertise levels - without fragmenting core design
workflow-mode: sequential
inputs:
  - impact_analysis: "Output from OP-3.2"
  - stress_test_results: "Output from OP-3.1"
  - flow_design: "Output from OP-2.2"
outputs:
  - adaptation_design:
      time_adaptations: "Fast track and thorough track versions"
      data_adaptations: "High data and low data versions"
      uncertainty_adaptations: "Exploration vs execution modes"
      expertise_adaptations: "Novice and expert modes"
      adaptation_mechanisms: "How system switches between modes"
validation:
  - Adaptations preserve core archetype physics
  - Mode switching is explicit and clear
  - Each adaptation is self-contained, not a hack
---

# OP-3.3: Design Adaptations

## Purpose
Create clean adaptations for common variations (time, data, uncertainty, expertise) while preserving system coherence. Adaptations are versions, not hacks.

## Philosophy
**"The system should have modes, not exceptions."**

Bad adaptation: Special cases and workarounds that fragment the design
Good adaptation: Coherent modes that share core physics but differ in parameters

## The 4 Adaptation Dimensions

### Dimension 1: Time (Fast ↔ Thorough)
**Variable:** How much time is available
**Trade-off:** Speed vs comprehensiveness

### Dimension 2: Data (Scarce ↔ Abundant)
**Variable:** How much information is available
**Trade-off:** Evidence-based vs assumption-based

### Dimension 3: Uncertainty (Explore ↔ Execute)
**Variable:** How much is known about the problem
**Trade-off:** Flexibility vs efficiency

### Dimension 4: Expertise (Novice ↔ Expert)
**Variable:** User's familiarity with domain
**Trade-off:** Guidance vs autonomy

## Process

### Step 1: Design Time Adaptations
**Action:** Create fast and thorough versions of the flow.

**Fast Track Mode:**
```yaml
mode: "Fast Track"
when: "Time pressure, urgency, or MVP scenario"

changes_from_baseline:
  phases: "Same phases, streamlined steps"
  decisions: "Smart defaults instead of full analysis"
  heuristics: "Aggressive shortcuts"
  validation: "Minimal validation, trust user"

example_transformations:
  - baseline: "Full JTBD analysis with user interview"
    fast_track: "Quick JTBD inference from brief"

  - baseline: "Explore 3 archetype candidates with scoring"
    fast_track: "Use heuristic to pick most likely archetype"

  - baseline: "Detailed stress testing with 20 scenarios"
    fast_track: "Core stress test with 4 critical scenarios"

trade_offs:
  gains: ["10x faster", "Lower activation energy", "Bias to action"]
  losses: ["Higher error rate", "Less tailored", "May need rework"]

when_to_use:
  - "MVP or prototype scenario"
  - "Time-sensitive decision"
  - "Expert user who knows shortcuts"
```

**Thorough Track Mode:**
```yaml
mode: "Thorough Track"
when: "High stakes, first time, or learning scenario"

changes_from_baseline:
  phases: "Same phases, expanded steps"
  decisions: "Full trade-off analysis with examples"
  heuristics: "Include boundary conditions and exceptions"
  validation: "Comprehensive validation, paranoid checking"

example_transformations:
  - baseline: "JTBD analysis with standard questions"
    thorough: "JTBD analysis with user research and validation"

  - baseline: "Select archetype with scoring"
    thorough: "Explore and prototype multiple archetypes"

  - baseline: "4 stress tests"
    thorough: "8 stress tests + custom scenarios"

trade_offs:
  gains: ["Lower error rate", "Higher confidence", "Deeper insight"]
  losses: ["3x slower", "Higher cognitive load", "Risk of analysis paralysis"]

when_to_use:
  - "High-stakes decision"
  - "First-time user or complex domain"
  - "Regulatory or compliance requirements"
```

**Output format:**
```yaml
time_adaptations:
  fast_track:
    mode_name: "Fast Track"
    trigger_conditions: []
    modifications:
      - component: "Which part of system changes"
        baseline: "Normal version"
        fast_track: "Streamlined version"
        time_saving: "How much faster"

    trade_offs:
      gains: []
      losses: []

    when_to_use: []
    when_not_to_use: []

  thorough_track:
    mode_name: "Thorough Track"
    trigger_conditions: []
    modifications: []
    trade_offs: {}
    when_to_use: []
    when_not_to_use: []
```

### Step 2: Design Data Adaptations
**Action:** Create high-data and low-data versions.

**High Data Mode:**
```yaml
mode: "High Data"
when: "Abundant information, research available"

approach:
  - "Evidence-based decision making"
  - "Validate assumptions with data"
  - "Use statistical/analytical methods"
  - "Reference research and benchmarks"

example_adaptations:
  - component: "JTBD identification"
    high_data: "Analyze user research, interviews, behavioral data"

  - component: "Archetype selection"
    high_data: "Score based on empirical pattern matching"

  - component: "Decision engineering"
    high_data: "Use A/B test results, conversion data to set defaults"

strengths: ["Higher accuracy", "Defensible choices", "Pattern recognition"]
limitations: ["Slower", "Can miss novel patterns", "Data availability dependent"]
```

**Low Data Mode:**
```yaml
mode: "Low Data"
when: "Novel situation, no precedent, insufficient information"

approach:
  - "Assumption-based with explicit flagging"
  - "First principles reasoning"
  - "Analogies from adjacent domains"
  - "Iterative validation through experimentation"

example_adaptations:
  - component: "JTBD identification"
    low_data: "Infer from first principles, flag assumptions for validation"

  - component: "Archetype selection"
    low_data: "Use analogies to similar problems in other domains"

  - component: "Decision engineering"
    low_data: "Set defaults based on theory, plan A/B tests to validate"

strengths: ["Works in novel situations", "Faster start", "Tests assumptions"]
limitations: ["Higher error rate", "More iterations needed", "Assumption risk"]
```

**Output format:**
```yaml
data_adaptations:
  high_data:
    mode_name: "High Data"
    trigger_conditions: []
    approach: []
    example_adaptations: []
    strengths: []
    limitations: []

  low_data:
    mode_name: "Low Data"
    trigger_conditions: []
    approach: []
    example_adaptations: []
    strengths: []
    limitations: []

  hybrid:
    mode_name: "Progressive Data"
    description: "Start with low data mode, transition to high data as information accumulates"
    transition_triggers: []
```

### Step 3: Design Uncertainty Adaptations
**Action:** Create exploration and execution modes.

**Exploration Mode:**
```yaml
mode: "Exploration"
when: "Problem space unclear, need to discover"

characteristics:
  - "Bias toward flexibility over efficiency"
  - "Wider option space"
  - "Lower commitment thresholds"
  - "More iteration and backtracking"

example_adaptations:
  - component: "Scope definition"
    exploration: "Loose boundaries, expect evolution"

  - component: "Flow design"
    exploration: "Non-linear, allow backtracking freely"

  - component: "Decision points"
    exploration: "Easily reversible, encourage experimentation"

archetype_adjustments:
  - archetype: "SEQUENCER"
    exploration_version: "Allow phase revisiting, looser transitions"

  - archetype: "FRAMEWORK"
    exploration_version: "Wider boundaries, more degrees of freedom"

when_to_use:
  - "Novel problem domain"
  - "Innovation or R&D context"
  - "Early stage product development"
```

**Execution Mode:**
```yaml
mode: "Execution"
when: "Problem well-understood, need to deliver"

characteristics:
  - "Bias toward efficiency over flexibility"
  - "Narrower option space"
  - "Higher commitment thresholds"
  - "Linear progression, minimal backtracking"

example_adaptations:
  - component: "Scope definition"
    execution: "Tight boundaries, locked after approval"

  - component: "Flow design"
    execution: "Linear, forward-only progression"

  - component: "Decision points"
    execution: "Confirmation required, discourage changes"

archetype_adjustments:
  - archetype: "SEQUENCER"
    execution_version: "Strict sequence, no revisiting"

  - archetype: "FRAMEWORK"
    execution_version: "Tighter boundaries, fewer degrees of freedom"

when_to_use:
  - "Well-understood problem"
  - "Production or operations context"
  - "Scaling or repeatability focus"
```

**Output format:**
```yaml
uncertainty_adaptations:
  exploration:
    mode_name: "Exploration"
    trigger_conditions: []
    characteristics: []
    example_adaptations: []
    archetype_adjustments: []
    when_to_use: []

  execution:
    mode_name: "Execution"
    trigger_conditions: []
    characteristics: []
    example_adaptations: []
    archetype_adjustments: []
    when_to_use: []

  transition:
    from_exploration_to_execution:
      trigger: "What signals readiness to execute"
      checkpoint: "Validation before transition"
      lockdown: "What becomes fixed in execution mode"
```

### Step 4: Design Expertise Adaptations
**Action:** Create novice and expert modes.

**Novice Mode:**
```yaml
mode: "Novice"
when: "First-time user or unfamiliar domain"

support_level:
  - "High guidance and explanation"
  - "Progressive disclosure of complexity"
  - "Explicit waypoints and checkpoints"
  - "Rich heuristics and examples"

example_adaptations:
  - component: "Decision points"
    novice: "Show trade-offs explicitly, provide clear defaults"

  - component: "Heuristics"
    novice: "Surface automatically, explain rationale"

  - component: "Validation"
    novice: "Strict validation, prevent common mistakes"

  - component: "Feedback"
    novice: "Abundant, real-time, educational"

constraints:
  - "Can't skip steps"
  - "Must review explanations"
  - "Guardrails prevent advanced features"
```

**Expert Mode:**
```yaml
mode: "Expert"
when: "Experienced user, familiar domain"

support_level:
  - "Low guidance, assume knowledge"
  - "Full complexity available immediately"
  - "Minimal waypoints"
  - "Heuristics available but not intrusive"

example_adaptations:
  - component: "Decision points"
    expert: "Present options, minimal explanation"

  - component: "Heuristics"
    expert: "Available on demand, not pushed"

  - component: "Validation"
    expert: "Relaxed, trust user judgment"

  - component: "Feedback"
    expert: "Minimal, only critical warnings"

affordances:
  - "Can skip steps if dependencies met"
  - "Can override defaults"
  - "Can access advanced features"
```

**Output format:**
```yaml
expertise_adaptations:
  novice:
    mode_name: "Novice"
    trigger_conditions: []
    support_level: []
    example_adaptations: []
    constraints: []
    graduation_criteria: "When user can move to expert mode"

  expert:
    mode_name: "Expert"
    trigger_conditions: []
    support_level: []
    example_adaptations: []
    affordances: []

  adaptive:
    mode_name: "Adaptive Expertise"
    description: "System detects expertise level and adjusts"
    detection_signals: []
    graduation_triggers: []
```

### Step 5: Design Mode Switching Mechanisms
**Action:** Specify how system transitions between adaptation modes.

**Switching patterns:**

**Explicit Selection:**
```yaml
pattern: "User chooses mode at start"
mechanism: "Modal choice during initialization"
pros: ["Clear user control", "No surprise changes"]
cons: ["User may not know which mode fits", "Can't adapt dynamically"]

example:
  prompt: "How much time do you have?"
  options:
    - "I need this done in <30 min (Fast Track)"
    - "I have 2-3 hours (Standard)"
    - "I want to be thorough (Thorough Track)"
```

**Adaptive Detection:**
```yaml
pattern: "System detects mode based on behavior"
mechanism: "Observe user actions, infer appropriate mode"
pros: ["Seamless", "Doesn't require user to know modes"]
cons: ["Can misdetect", "Less explicit"]

example:
  signal: "User skipping explanations, moving fast"
  inference: "Likely expert, reduce guidance"
  action: "Transition to expert mode, notify user"
```

**Progressive Transition:**
```yaml
pattern: "Mode evolves as context becomes clear"
mechanism: "Start conservative, unlock modes as system learns"
pros: ["Safe default", "Graceful adaptation"]
cons: ["Slower to full capability"]

example:
  start: "Novice mode with full guidance"
  signal: "User demonstrates competence (e.g., makes good decisions without help)"
  transition: "Offer expert mode, explain differences"
```

**Hybrid Switching:**
```yaml
pattern: "Some dimensions explicit, others adaptive"
mechanism: "User sets time/data modes, system adapts expertise/uncertainty"
pros: ["Balance control and adaptability"]
cons: ["More complex to implement"]
```

**Output format:**
```yaml
adaptation_mechanisms:
  mode_selection:
    - dimension: "Time|Data|Uncertainty|Expertise"
      switching_pattern: "Explicit|Adaptive|Progressive|Hybrid"
      mechanism: "How switching occurs"
      user_control: "How much user can override"

  transition_design:
    - from_mode: "Starting mode"
      to_mode: "Target mode"
      trigger: "What causes transition"
      notification: "How user is informed"
      reversibility: "Can user switch back?"

  mode_coherence:
    valid_combinations: "Which mode combos make sense"
    invalid_combinations: "Which mode combos conflict"
    default_bundle: "Default mode configuration"
```

## Human Checkpoint
**When:** After adaptation design, before risk identification

**Present to user:**
```
I've designed adaptations for common variations:

TIME ADAPTATIONS:
- Fast Track: [description, time savings]
- Thorough Track: [description, depth added]

DATA ADAPTATIONS:
- High Data: [when to use]
- Low Data: [when to use]

UNCERTAINTY ADAPTATIONS:
- Exploration: [characteristics]
- Execution: [characteristics]

EXPERTISE ADAPTATIONS:
- Novice: [support level]
- Expert: [support level]

MODE SWITCHING:
You'll choose [these dimensions] explicitly.
System will adapt [these dimensions] automatically.

EXAMPLE: If you're [time-pressured + low data + exploring],
the system will [specific configuration].

Do these adaptations cover your use cases?
Are there other variations I should design for?
```

## Output Template
```yaml
adaptation_design:
  time_adaptations: {}
  data_adaptations: {}
  uncertainty_adaptations: {}
  expertise_adaptations: {}

  adaptation_mechanisms: {}

  adaptation_matrix:
    - scenario: "Specific combination of conditions"
      recommended_modes:
        time: "Fast|Standard|Thorough"
        data: "High|Low|Progressive"
        uncertainty: "Explore|Execute|Hybrid"
        expertise: "Novice|Adaptive|Expert"

  metadata:
    total_adaptations: 0
    valid_combinations: 0
    mode_complexity: "Simple|Moderate|Complex"
```

## Success Criteria
- **Coherence:** Adaptations preserve core archetype physics
- **Coverage:** Common variations addressed
- **Clarity:** Mode switching is explicit and understandable
- **Self-containment:** Each mode is complete, not a hack
- **Appropriateness:** Adaptations match real use cases

## Common Pitfalls
- ❌ Creating special cases instead of coherent modes
- ❌ Too many modes (combinatorial explosion)
- ❌ Modes that violate archetype physics
- ❌ Implicit mode switching that confuses users
- ❌ Designing for theoretical variations that never happen

## Next Task
→ OP-3.4: Identify Risks
