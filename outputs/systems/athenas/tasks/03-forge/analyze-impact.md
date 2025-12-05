---
task-id: OP-3.2
name: Analyze Impact
purpose: Analyze 2nd and 3rd order systemic consequences - how the system affects behavior, workflows, and organizations beyond its immediate function
workflow-mode: sequential
inputs:
  - stress_test_results: "Output from OP-3.1"
  - flow_design: "Output from OP-2.2"
  - jtbd_analysis: "Output from OP-1.2"
outputs:
  - impact_analysis:
      behavioral_effects: "How system changes user behavior"
      workflow_integration: "How system affects broader workflows"
      organizational_impact: "How system affects teams/culture"
      unintended_consequences: "Emergent effects not intended"
      systemic_risks: "Long-term risks from widespread adoption"
validation:
  - 2nd order effects identified (effects of effects)
  - Negative consequences acknowledged, not just positive
  - Organizational dynamics considered, not just individual use
---

# OP-3.2: Analyze Impact

## Purpose
Look beyond the immediate function to understand how the system will change behavior, workflows, and organizations. Every system has 2nd and 3rd order effects—better to anticipate than be surprised.

## Philosophy
**"First-order thinking is fast and easy. Second-order thinking is slower and harder, but produces better results."** - Ray Dalio

Most system failures come not from broken features but from unforeseen consequences of working features.

## Impact Analysis Framework

### Order of Effects
**1st Order:** Direct, immediate effect (what system does)
**2nd Order:** Effect of the effect (what changes because of 1st order)
**3rd Order:** Effect of 2nd order (systemic changes over time)

**Example:**
- 1st: System automates task X
- 2nd: Users never learn how to do X manually
- 3rd: Organization becomes dependent, loses capability

## Process

### Step 1: Analyze Behavioral Effects
**Action:** Identify how system will change user behavior patterns.

**Behavioral change categories:**

**Habit Formation:**
```yaml
effect: "System creates new habit"
example: "Users check system daily instead of weekly"
positive: "Increased engagement, better outcomes"
negative: "Dependency, anxiety when unavailable"
second_order: "Users stop using alternative methods"
third_order: "Skills atrophy, knowledge loss"
```

**Cognitive Offloading:**
```yaml
effect: "System takes over cognitive task"
example: "System makes decisions users used to make"
positive: "Faster decisions, reduced cognitive load"
negative: "Loss of expertise, blind trust in system"
second_order: "Users can't evaluate system recommendations"
third_order: "Critical thinking skills decline"
```

**Behavior Shaping:**
```yaml
effect: "System incentivizes certain behaviors"
example: "System rewards speed over thoroughness"
positive: "Users move faster, ship more"
negative: "Quality drops, shortcuts become norm"
second_order: "Quality culture erodes"
third_order: "Technical debt accumulates"
```

**Social Signaling:**
```yaml
effect: "System use becomes status marker"
example: "Using the system signals competence"
positive: "Increased adoption, network effects"
negative: "Pressure to use even when inappropriate"
second_order: "Stigma for not using system"
third_order: "Monoculture, loss of diversity"
```

**Output format:**
```yaml
behavioral_effects:
  - effect_type: "HabitFormation|CognitiveOffloading|BehaviorShaping|SocialSignaling"
    description: "What changes in user behavior"

    first_order: "Immediate behavior change"
    second_order: "Consequence of first order"
    third_order: "Long-term systemic effect"

    valence:
      positive: []
      negative: []
      ambiguous: []

    mitigation: "How to reduce negative effects"
    amplification: "How to increase positive effects"
```

### Step 2: Analyze Workflow Integration
**Action:** Understand how system fits into broader workflows.

**Integration patterns:**

**Workflow Disruption:**
```yaml
pattern: "System requires changing existing workflow"
example: "Team must pause work to use system"
positive: "Forces intentional process"
negative: "Interruption, flow disruption"
integration_friction: "High initial, decreases with habit"
```

**Workflow Dependency:**
```yaml
pattern: "Existing workflow becomes dependent on system"
example: "Workflow can't proceed without system output"
positive: "System becomes essential, high value"
negative: "Single point of failure, brittleness"
integration_risk: "What happens if system unavailable?"
```

**Workflow Proliferation:**
```yaml
pattern: "System enables new workflows not previously possible"
example: "System makes new collaboration patterns feasible"
positive: "Innovation, new capabilities"
negative: "Complexity explosion, coordination overhead"
integration_challenge: "How to govern new workflows?"
```

**Workflow Obsolescence:**
```yaml
pattern: "System makes old workflows obsolete"
example: "Manual process no longer needed"
positive: "Efficiency gain, cost reduction"
negative: "Job displacement, skill loss"
integration_transition: "How to manage the change?"
```

**Output format:**
```yaml
workflow_integration:
  - pattern: "Disruption|Dependency|Proliferation|Obsolescence"
    description: "How system affects workflow"

    current_state: "How workflow works today"
    future_state: "How workflow works with system"
    transition_path: "How to get from current to future"

    impacts:
      efficiency: "Faster|Slower|Same"
      quality: "Better|Worse|Same"
      coordination: "Easier|Harder|Same"
      skills_required: "Higher|Lower|Different"

    risks:
      - risk: "What could go wrong"
        likelihood: "High|Medium|Low"
        impact: "Critical|High|Medium|Low"
        mitigation: "How to prevent/reduce"
```

### Step 3: Analyze Organizational Impact
**Action:** Assess how system affects teams, culture, and power dynamics.

**Organizational dimensions:**

**Power Dynamics:**
```yaml
dimension: "Who gains/loses influence"
example: "System centralizes decision-making"
winners: ["Roles that gain power"]
losers: ["Roles that lose power"]
conflict_potential: "High|Medium|Low"
resolution_strategy: "How to manage power shift"
```

**Information Flows:**
```yaml
dimension: "How information moves"
example: "System creates transparency (or opacity)"
current_pattern: "Who knows what today"
future_pattern: "Who knows what with system"
disintermediation: "Who gets cut out"
information_asymmetry: "Who gains/loses informational advantage"
```

**Cultural Effects:**
```yaml
dimension: "How system affects culture"
example: "System enforces process discipline"
cultural_alignment: "Does this fit existing culture?"
cultural_resistance: "Who will resist and why?"
cultural_evolution: "How will culture change?"
identity_impact: "How does this affect 'who we are'?"
```

**Coordination Costs:**
```yaml
dimension: "How system affects coordination overhead"
example: "System requires more alignment meetings"
coordination_increase: "New coordination required"
coordination_decrease: "Coordination eliminated"
net_effect: "More|Less|Different coordination"
scaling_impact: "How this changes as team grows"
```

**Output format:**
```yaml
organizational_impact:
  power_dynamics:
    - shift: "What changes in power structure"
      winners: []
      losers: []
      conflict_potential: "High|Medium|Low"
      resolution_strategy: ""

  information_flows:
    - change: "How information movement changes"
      transparency_impact: "More|Less|Different"
      disintermediated_roles: []
      new_gatekeepers: []

  cultural_effects:
    - effect: "Cultural change"
      alignment: "Fits|Challenges|Neutral"
      resistance: "Expected resistance"
      evolution: "Long-term cultural shift"

  coordination_costs:
    - change: "Coordination change"
      new_coordination: []
      eliminated_coordination: []
      net_effect: "More|Less|Different"
      scaling_impact: ""
```

### Step 4: Identify Unintended Consequences
**Action:** Surface emergent effects not part of original design.

**Unintended consequence patterns:**

**Cobra Effect:**
```yaml
pattern: "Incentive produces opposite of intended effect"
example: "System rewards quantity, quality collapses"
mechanism: "Metric becomes target, gaming begins"
detection: "How to notice this is happening"
prevention: "How to design against this"
```

**Campbell's Law:**
```yaml
pattern: "Measured metric becomes distorted"
example: "System tracks speed, users fake completion"
mechanism: "Pressure to optimize metric corrupts it"
detection: "How to notice gaming"
prevention: "How to maintain metric validity"
```

**Jevons Paradox:**
```yaml
pattern: "Efficiency gain leads to increased consumption"
example: "System makes task faster, users do 10x more tasks"
mechanism: "Reduced friction enables overuse"
detection: "How to notice overuse"
prevention: "How to set healthy boundaries"
```

**Shifting Baseline:**
```yaml
pattern: "New normal makes old capabilities obsolete"
example: "System is so good, manual skills disappear"
mechanism: "Generational knowledge loss"
detection: "How to notice capability erosion"
prevention: "How to preserve essential skills"
```

**Output format:**
```yaml
unintended_consequences:
  - consequence: "Emergent effect not intended"
    pattern: "CobraEffect|CampbellsLaw|JevonsParadox|ShiftingBaseline|Other"
    mechanism: "Why this emerges"

    likelihood: "High|Medium|Low"
    severity: "Critical|High|Medium|Low"

    detection:
      early_warning_signals: []
      monitoring_approach: ""

    mitigation:
      design_change: "How to prevent through design"
      policy: "How to prevent through policy"
      education: "How to prevent through user education"
```

### Step 5: Assess Systemic Risks
**Action:** Evaluate long-term risks from widespread adoption.

**Risk categories:**

**Systemic Dependency:**
```yaml
risk: "System becomes critical infrastructure"
scenario: "Widespread adoption makes system indispensable"
consequence_if_fails: "Cascading failures across ecosystem"
fragility: "How vulnerable is the system?"
resilience_strategy: "How to build redundancy/fallbacks"
```

**Monoculture Risk:**
```yaml
risk: "System homogenizes approaches, reduces diversity"
scenario: "Everyone uses same system, same methods"
consequence_if_wrong: "Widespread failure, no alternatives"
diversity_loss: "What approaches disappear?"
hedge_strategy: "How to maintain diversity"
```

**Emergent Complexity:**
```yaml
risk: "System interactions create unpredictable complexity"
scenario: "Multiple systems using this system create feedback loops"
consequence: "Uncontrollable emergent behavior"
controllability: "Can this be governed?"
containment_strategy: "How to limit complexity explosion"
```

**Value Lock-In:**
```yaml
risk: "System embeds values that become hard to change"
scenario: "System's assumptions become cultural norms"
consequence: "Alternative values become illegitimate"
value_rigidity: "How hard to change course later?"
flexibility_strategy: "How to keep values adaptable"
```

**Output format:**
```yaml
systemic_risks:
  - risk_type: "SystemicDependency|MonocultureRisk|EmergentComplexity|ValueLockIn"
    description: "What could go wrong at scale"

    scenario: "How this manifests"
    probability: "High|Medium|Low (with wide adoption)"
    impact: "Catastrophic|Severe|Moderate|Minor"

    consequences:
      immediate: []
      long_term: []
      irreversible: []

    mitigation:
      prevention: "How to prevent risk"
      monitoring: "How to detect early"
      response: "What to do if risk materializes"
```

## Human Checkpoint
**When:** After impact analysis, before adaptation design

**Present to user:**
```
I've analyzed the 2nd and 3rd order effects of your system:

BEHAVIORAL EFFECTS:
- Positive: [key beneficial changes]
- Negative: [key concerning changes]
- 2nd order: [downstream consequences]

WORKFLOW INTEGRATION:
- This system will [disrupt|enable|replace] existing workflows
- New dependencies: [list]
- Obsolete processes: [list]

ORGANIZATIONAL IMPACT:
- Power dynamics: [who wins/loses]
- Cultural fit: [alignment or tension]
- Coordination: [more or less overhead]

UNINTENDED CONSEQUENCES (likely):
- [Consequence 1]: [why this emerges]
- [Consequence 2]: [why this emerges]

SYSTEMIC RISKS (if widely adopted):
- [Risk 1]: [scenario and severity]
- [Risk 2]: [scenario and severity]

HARD TRUTH: This system will [uncomfortable consequence].
Are you prepared for this?
What mitigations should we prioritize?
```

## Output Template
```yaml
impact_analysis:
  behavioral_effects: []
  workflow_integration: []
  organizational_impact: {}
  unintended_consequences: []
  systemic_risks: []

  impact_summary:
    net_positive_effects: []
    net_negative_effects: []
    ambiguous_effects: []
    highest_concern: "Most worrying consequence"
    mitigation_priorities: []

  metadata:
    analysis_depth: "Comprehensive|Moderate|Surface"
    confidence: "High|Medium|Low"
    analyzed_at: "ISO timestamp"
```

## Success Criteria
- **2nd order thinking:** Effects of effects identified, not just direct effects
- **Honesty:** Negative consequences acknowledged, not hidden
- **Organizational awareness:** Team/cultural dynamics considered
- **Systemic view:** Long-term, large-scale risks assessed
- **Actionability:** Mitigations proposed for key concerns

## Common Pitfalls
- ❌ Only analyzing positive effects
- ❌ Stopping at 1st order (direct effects)
- ❌ Ignoring organizational politics
- ❌ Assuming users will use system as intended
- ❌ Dismissing unintended consequences as unlikely

## Next Task
→ OP-3.3: Design Adaptations
