---
task-id: OP-3.4
name: Identify Risks
purpose: Identify operational, adoption, and ethical risks - what could go wrong in deployment, usage, and at scale
workflow-mode: sequential
inputs:
  - impact_analysis: "Output from OP-3.2"
  - stress_test_results: "Output from OP-3.1"
  - adaptation_design: "Output from OP-3.3"
outputs:
  - risk_catalog:
      operational_risks: "What breaks in execution"
      adoption_risks: "What prevents uptake"
      ethical_risks: "What causes harm"
      mitigation_strategies: "How to reduce each risk"
      residual_risks: "Risks that can't be eliminated"
validation:
  - All three risk categories assessed
  - Likelihood and impact rated for each risk
  - Mitigation strategies practical and specific
  - Residual risks explicitly acknowledged
---

# OP-3.4: Identify Risks

## Purpose
Systematically identify operational, adoption, and ethical risks before deployment. Every system has risks—the question is whether we acknowledge and plan for them.

## Philosophy
**"Hope is not a strategy. Optimism is not a plan."**

Risks don't disappear by ignoring them. They're discovered painfully in production or, worse, they cause harm quietly at scale.

## The 3 Risk Categories

### Operational Risks
**What could break in execution?**
- System failures, errors, edge cases
- Performance degradation
- Maintenance and support burdens
- Dependency vulnerabilities

### Adoption Risks
**What could prevent usage?**
- User resistance or confusion
- Organizational barriers
- Integration difficulties
- Competitive disadvantages

### Ethical Risks
**What could cause harm?**
- Unintended consequences on vulnerable groups
- Bias amplification
- Privacy violations
- Power concentration or abuse

## Process

### Step 1: Identify Operational Risks
**Action:** Catalog what could break, degrade, or fail operationally.

**Operational risk categories:**

**System Failure:**
```yaml
risk: "Core system breaks or becomes unavailable"
scenarios:
  - "Critical component fails"
  - "Dependency becomes unavailable"
  - "Performance degrades under load"
  - "Data corruption or loss"

likelihood: "How likely this is"
impact: "What happens if this occurs"

detection:
  - "How to know this is happening"
  - "Early warning signals"

mitigation:
  prevention: "How to prevent this"
  graceful_degradation: "How system fails safely"
  recovery: "How to restore service"
```

**Edge Case Failure:**
```yaml
risk: "System works for common cases, fails for edge cases"
scenarios:
  - "Unusual input combination not handled"
  - "Rare workflow state causes error"
  - "Assumption violated in specific context"

examples:
  - "User provides [specific edge case], system crashes"

likelihood: "How likely edge cases are encountered"
impact: "Severity of failure"

mitigation:
  - "Expand stress testing to cover this"
  - "Add validation to detect and reject edge case"
  - "Graceful error message explaining limitation"
```

**Maintenance Burden:**
```yaml
risk: "System becomes expensive or difficult to maintain"
scenarios:
  - "Complexity spirals out of control"
  - "Original creator leaves, no one can maintain"
  - "Adaptation needs exceed design flexibility"

likelihood: "How likely maintenance becomes unsustainable"
impact: "Cost and difficulty of maintenance"

mitigation:
  - "Document thoroughly"
  - "Keep design simple"
  - "Build adaptation hooks"
  - "Plan for succession"
```

**Dependency Risk:**
```yaml
risk: "System depends on external components that could fail or change"
scenarios:
  - "Third-party service becomes unavailable"
  - "Dependency changes breaking API"
  - "License or terms of service change"
  - "Vendor goes out of business"

dependencies:
  - dependency: "External component"
    criticality: "Critical|High|Medium|Low"
    alternatives: "Fallback options"

mitigation:
  - "Reduce dependencies"
  - "Use stable, standard dependencies"
  - "Have fallback options"
  - "Abstract dependency behind interface"
```

**Output format:**
```yaml
operational_risks:
  - risk_id: "OP-R-1"
    category: "SystemFailure|EdgeCase|Maintenance|Dependency"
    description: "What goes wrong"

    scenarios: []

    likelihood: "High|Medium|Low"
    impact: "Critical|High|Medium|Low"
    risk_score: "likelihood × impact"

    detection:
      early_warning_signals: []
      monitoring_approach: ""

    mitigation:
      prevention: []
      graceful_degradation: ""
      recovery: ""

    residual_risk: "Risk remaining after mitigation"
```

### Step 2: Identify Adoption Risks
**Action:** Catalog what could prevent users from adopting or succeeding with the system.

**Adoption risk categories:**

**User Resistance:**
```yaml
risk: "Users resist or reject the system"
scenarios:
  - "System too complex for target users"
  - "System requires behavior change users resist"
  - "System perceived as threatening (job security, status)"
  - "System feels like busywork, not helpful"

root_causes:
  - "Why users might resist"

likelihood: "How likely resistance is"
impact: "What happens if users don't adopt"

mitigation:
  - "Simplify onboarding"
  - "Demonstrate clear value early"
  - "Address fears explicitly"
  - "Make adoption incremental, not all-or-nothing"
```

**Organizational Barriers:**
```yaml
risk: "Organization prevents or undermines adoption"
scenarios:
  - "No executive sponsorship"
  - "Conflicts with existing processes or systems"
  - "No resources allocated for implementation"
  - "Political resistance from stakeholders"

barriers:
  - barrier: "Specific organizational obstacle"
    stakeholder: "Who creates this barrier"
    motivation: "Why they resist"

mitigation:
  - "Secure executive buy-in early"
  - "Identify and address political concerns"
  - "Phase rollout to reduce disruption"
  - "Create champions and early wins"
```

**Integration Difficulty:**
```yaml
risk: "System is hard to integrate with existing workflows/tools"
scenarios:
  - "Requires manual data entry (no integration)"
  - "Doesn't fit existing workflow patterns"
  - "Technical integration is complex or impossible"
  - "Requires abandoning existing tools"

integration_points:
  - point: "Where integration is needed"
    difficulty: "High|Medium|Low"
    blocker: "What makes this hard"

mitigation:
  - "Design for integration from start"
  - "Provide adapters for common tools"
  - "Support gradual migration, not big bang"
  - "Document integration patterns"
```

**Competitive Disadvantage:**
```yaml
risk: "Alternative approaches are more attractive"
scenarios:
  - "Existing solution is 'good enough'"
  - "Competitor has better feature set"
  - "DIY approach seems simpler"
  - "Switching costs exceed perceived benefit"

alternatives:
  - alternative: "Competing approach"
    advantages: "Why it might be preferred"
    disadvantages: "Why it might not fit"

mitigation:
  - "Differentiate clearly"
  - "Lower switching costs"
  - "Provide migration path from alternatives"
  - "Focus on unique value proposition"
```

**Output format:**
```yaml
adoption_risks:
  - risk_id: "AD-R-1"
    category: "UserResistance|OrganizationalBarriers|Integration|Competition"
    description: "What prevents adoption"

    scenarios: []
    root_causes: []

    likelihood: "High|Medium|Low"
    impact: "Critical|High|Medium|Low"

    affected_stakeholders: []

    mitigation:
      prevention: []
      enablement: []
      incentives: []

    success_indicators: "How to measure if mitigation works"
```

### Step 3: Identify Ethical Risks
**Action:** Catalog potential harms, especially to vulnerable or marginalized groups.

**Ethical risk categories:**

**Harm to Vulnerable Groups:**
```yaml
risk: "System causes disproportionate harm to specific groups"
scenarios:
  - "System assumes access/resources some lack"
  - "System requires capabilities some don't have"
  - "System marginalizes already marginalized voices"
  - "System benefits privileged, burdens vulnerable"

vulnerable_groups:
  - group: "Who is at risk"
    vulnerability: "Why they're vulnerable"
    harm_mechanism: "How system harms them"

examples:
  - "People without internet access can't use system"
  - "System requires language proficiency some lack"

mitigation:
  - "Design for accessibility"
  - "Provide alternative paths"
  - "Test with diverse users"
  - "Explicit exclusion criteria (acknowledge who it's not for)"
```

**Bias Amplification:**
```yaml
risk: "System amplifies existing biases or creates new ones"
scenarios:
  - "System trained on biased data"
  - "System design reflects designer bias"
  - "System rewards dominant culture norms"
  - "System creates feedback loops that increase bias"

bias_sources:
  - source: "Where bias enters system"
    mechanism: "How bias is amplified"
    consequence: "Downstream effects"

mitigation:
  - "Audit for bias in design"
  - "Test with diverse scenarios"
  - "Build feedback mechanisms to surface bias"
  - "Explicit bias acknowledgment and limitations"
```

**Privacy Violation:**
```yaml
risk: "System collects, exposes, or misuses personal information"
scenarios:
  - "System requires more data than necessary"
  - "System stores sensitive data insecurely"
  - "System shares data without clear consent"
  - "System enables surveillance or tracking"

data_flows:
  - data_type: "What data is collected"
    necessity: "Why it's needed"
    sensitivity: "How sensitive it is"
    protection: "How it's protected"

mitigation:
  - "Minimize data collection"
  - "Anonymous/pseudonymous where possible"
  - "Encrypt sensitive data"
  - "Clear consent and opt-out"
  - "Regular privacy audits"
```

**Power Concentration:**
```yaml
risk: "System concentrates power, enabling abuse"
scenarios:
  - "System gives gatekeepers excessive control"
  - "System creates information asymmetries"
  - "System enables manipulation or coercion"
  - "System is weaponized against users"

power_dynamics:
  - actor: "Who gains power"
    mechanism: "How power is gained"
    abuse_potential: "How power could be abused"

mitigation:
  - "Distribute power where possible"
  - "Transparency and auditability"
  - "User control and data portability"
  - "Checks and balances in design"
```

**Output format:**
```yaml
ethical_risks:
  - risk_id: "ETH-R-1"
    category: "HarmToVulnerable|BiasAmplification|Privacy|PowerConcentration"
    description: "What harm could occur"

    scenarios: []

    affected_groups: []
    harm_mechanism: "How harm occurs"

    severity: "Catastrophic|Severe|Moderate|Minor"
    reversibility: "Can harm be undone?"

    mitigation:
      design_changes: []
      policy_guardrails: []
      monitoring: "How to detect harm occurring"

    residual_risk: "Harm that can't be eliminated"
    disclosure: "What users should be told about this risk"
```

### Step 4: Assess and Prioritize Risks
**Action:** Score and prioritize risks for mitigation.

**Risk scoring:**
```yaml
risk_score_calculation:
  likelihood:
    high: 3  # Will probably happen
    medium: 2  # Might happen
    low: 1  # Unlikely to happen

  impact:
    critical: 4  # Catastrophic consequences
    high: 3  # Major consequences
    medium: 2  # Significant consequences
    low: 1  # Minor consequences

  risk_score: likelihood × impact
  priority: "Critical (10-12), High (6-9), Medium (4-6), Low (1-3)"
```

**Mitigation prioritization:**
```yaml
mitigation_priority:
  critical:
    - "Must address before deployment"
    - "No launch without mitigation plan"

  high:
    - "Address in initial release or shortly after"
    - "Monitor closely"

  medium:
    - "Address in future iterations"
    - "Document as known limitation"

  low:
    - "Accept as residual risk"
    - "Revisit if likelihood/impact changes"
```

**Output format:**
```yaml
risk_assessment:
  - risk_id: "Reference to risk"
    risk_score: 0
    priority: "Critical|High|Medium|Low"

    mitigation_plan:
      actions: []
      timeline: "When to implement"
      owner: "Who is responsible"
      success_criteria: "How to know mitigation worked"

    residual_risk:
      description: "Risk remaining after mitigation"
      acceptance: "Why this residual risk is acceptable"
      disclosure: "What to communicate about this risk"
```

### Step 5: Document Residual Risks
**Action:** Explicitly acknowledge risks that cannot be fully eliminated.

**Residual risk template:**
```yaml
residual_risk:
  risk: "What risk remains"

  why_not_eliminated:
    - "Fundamental trade-off"
    - "Resource constraint"
    - "Technical limitation"
    - "Acceptable risk given context"

  monitoring:
    - "How to watch for this risk manifesting"

  contingency:
    - "What to do if risk materializes"

  disclosure:
    - "How to communicate this risk to users"
    - "What warnings or documentation to provide"

  review_trigger:
    - "When to reassess this risk"
```

## Human Checkpoint
**When:** After risk identification, before crystallization phase

**Present to user:**
```
I've identified risks across three categories:

OPERATIONAL RISKS:
- Critical: [count] - [top risk]
- High: [count] - [top risk]

ADOPTION RISKS:
- Critical: [count] - [top risk]
- High: [count] - [top risk]

ETHICAL RISKS:
- Critical: [count] - [top risk]
- High: [count] - [top risk]

MITIGATION PRIORITIES:
1. [Risk 1]: [mitigation plan]
2. [Risk 2]: [mitigation plan]
3. [Risk 3]: [mitigation plan]

RESIDUAL RISKS (cannot fully eliminate):
- [Risk 1]: [why we accept this]
- [Risk 2]: [why we accept this]

HARD QUESTIONS:
- Are you comfortable with [residual risk]?
- Who should own [mitigation action]?
- What's your red line for ethical risks?
```

**Elicit:** User's risk tolerance and mitigation priorities

## Output Template
```yaml
risk_catalog:
  operational_risks: []
  adoption_risks: []
  ethical_risks: []

  risk_assessment: []

  residual_risks: []

  risk_metrics:
    total_risks_identified: 0
    critical_risks: 0
    high_risks: 0
    medium_risks: 0
    low_risks: 0

    mitigated_risks: 0
    residual_risks: 0

  metadata:
    risk_analysis_depth: "Comprehensive|Moderate|Surface"
    confidence: "High|Medium|Low"
```

## Success Criteria
- **Comprehensiveness:** All three risk categories assessed
- **Honesty:** Real risks acknowledged, not minimized
- **Specificity:** Concrete scenarios, not vague concerns
- **Actionability:** Clear mitigation strategies
- **Transparency:** Residual risks explicitly disclosed

## Common Pitfalls
- ❌ Only identifying operational risks, ignoring adoption/ethical
- ❌ Generic risks that apply to anything
- ❌ Downplaying risks to avoid difficult conversations
- ❌ Mitigation strategies that are vague or impractical
- ❌ Hiding residual risks instead of disclosing them

## Next Phase
→ OP-4: Cristalização (Crystallization)
→ OP-4.1: Refine Clarity
