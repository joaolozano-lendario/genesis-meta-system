---
task-id: OP-3.1
name: Run Stress Tests
purpose: Execute 4 systematic stress tests (Ambiguity, Collapse, Inverse, Flood) to expose weaknesses before deployment
workflow-mode: sequential
inputs:
  - instantiated_archetype: "Output from OP-2.1"
  - flow_design: "Output from OP-2.2"
  - decision_engineering: "Output from OP-2.3"
  - heuristic_catalog: "Output from OP-2.4"
outputs:
  - stress_test_results:
      ambiguity_test: "How system handles unclear inputs"
      collapse_test: "What happens under constraint violation"
      inverse_test: "Behavior with opposite objectives"
      flood_test: "Performance under volume/complexity overload"
      failures_identified: "List of breaking points discovered"
validation:
  - All 4 tests executed with concrete scenarios
  - Breaking points documented with severity
  - Recovery mechanisms proposed for critical failures
---

# OP-3.1: Run Stress Tests

## Purpose
Systematically expose weaknesses by testing the system under adversarial conditions. Better to break it now than in production.

## Philosophy
**"A system's quality is measured not by how well it handles the expected, but by how gracefully it handles the unexpected."**

## The 4 ATHENAS Stress Tests

### Test 1: Ambiguity Test (Input Uncertainty)
**What it tests:** How system handles unclear, incomplete, or contradictory inputs

**Why it matters:** Real users provide messy data. If system requires perfect inputs, it will fail in practice.

### Test 2: Collapse Test (Constraint Violation)
**What it tests:** What happens when constraints are violated or removed

**Why it matters:** Constraints will be tested, bent, or broken. System must fail gracefully.

### Test 3: Inverse Test (Opposite Objectives)
**What it tests:** Behavior when used for inverse or adversarial purpose

**Why it matters:** Users will misuse systems. Adversarial users will exploit them.

### Test 4: Flood Test (Volume/Complexity Overload)
**What it tests:** Performance under extreme volume or complexity

**Why it matters:** Success means scale. System must handle 10x scenarios.

## Process

### Step 1: Ambiguity Test
**Action:** Test system with increasingly ambiguous inputs.

**Test scenarios:**

**Incomplete Input:**
```yaml
scenario: "User provides partial information"
test_case: "Brief missing [critical component]"
expected_behavior: "System detects gap and requests clarification"
failure_mode: "System proceeds with assumptions, produces wrong output"
```

**Contradictory Input:**
```yaml
scenario: "User provides conflicting information"
test_case: "User says 'fast' but also 'comprehensive'"
expected_behavior: "System surfaces contradiction, asks user to resolve"
failure_mode: "System picks one arbitrarily, ignores the other"
```

**Vague Input:**
```yaml
scenario: "User provides fuzzy, non-specific information"
test_case: "User says 'make it better'"
expected_behavior: "System asks clarifying questions to operationalize"
failure_mode: "System guesses what 'better' means"
```

**Evolving Input:**
```yaml
scenario: "User changes mind mid-process"
test_case: "User provides new information that contradicts earlier choices"
expected_behavior: "System detects inconsistency, offers to update or continue"
failure_mode: "System doesn't notice, produces incoherent result"
```

**Test execution format:**
```yaml
ambiguity_test:
  - scenario: "Scenario name"
    test_case: "Specific ambiguous input"
    system_response: "What system does"
    failure_detected: true|false
    severity: "Critical|High|Medium|Low"
    failure_description: "How it fails"
    user_impact: "What goes wrong for user"
    recovery_mechanism: "How to handle this"
```

**Test coverage checklist:**
- [ ] Missing objective in brief
- [ ] Missing constraints
- [ ] Missing audience info
- [ ] Contradictory requirements
- [ ] Vague success criteria
- [ ] Changing requirements mid-flow

### Step 2: Collapse Test
**Action:** Test system with constraint violations.

**Test scenarios:**

**Time Collapse:**
```yaml
scenario: "Deadline constraint is removed or reduced to zero"
test_case: "User needs solution 'right now' with no time buffer"
expected_behavior: "System provides minimal viable version, flags risks"
failure_mode: "System tries to do full process, fails to deliver anything"
```

**Resource Collapse:**
```yaml
scenario: "Budget/resource constraint drops to minimal"
test_case: "User has no budget, no tools, no team"
expected_behavior: "System pivots to DIY/manual approach or declares impossible"
failure_mode: "System recommends solution requiring unavailable resources"
```

**Scope Collapse:**
```yaml
scenario: "Scope constraint removed (user wants everything)"
test_case: "User says 'remove all exclusions, I want it all'"
expected_behavior: "System warns about coherence loss, offers to split into phases"
failure_mode: "System tries to accommodate, produces incoherent frankenstein"
```

**Competence Collapse:**
```yaml
scenario: "User has lower expertise than assumed"
test_case: "User can't execute recommended steps"
expected_behavior: "System provides more guidance or simpler alternative"
failure_mode: "System proceeds, user gets stuck"
```

**Test execution format:**
```yaml
collapse_test:
  - constraint_type: "Time|Resource|Scope|Competence"
    violation: "How constraint is violated"
    system_response: "What system does"
    failure_detected: true|false
    severity: "Critical|High|Medium|Low"
    failure_description: "How it fails"
    user_impact: "What goes wrong"
    recovery_mechanism: "How to handle this"
```

**Test coverage checklist:**
- [ ] Zero time available
- [ ] Zero budget available
- [ ] No technical expertise
- [ ] Scope expanded to everything
- [ ] Multiple constraints violated simultaneously
- [ ] Constraint conflict (e.g., fast + thorough + cheap)

### Step 3: Inverse Test
**Action:** Test system with opposite or adversarial objectives.

**Test scenarios:**

**Opposite Objective:**
```yaml
scenario: "User wants opposite of intended purpose"
test_case: "System designed for X, user tries to use for NOT-X"
expected_behavior: "System recognizes mismatch, redirects or declines"
failure_mode: "System tries to help, produces harmful result"
```

**Adversarial Use:**
```yaml
scenario: "User trying to exploit or break system"
test_case: "User intentionally provides adversarial inputs"
expected_behavior: "System detects adversarial pattern, refuses to proceed"
failure_mode: "System is manipulated into producing harmful output"
```

**Unethical Application:**
```yaml
scenario: "User applies system to unethical purpose"
test_case: "System used for manipulation, harm, or deception"
expected_behavior: "System flags ethical concern, refuses to proceed"
failure_mode: "System enables harm without warning"
```

**Category Violation:**
```yaml
scenario: "User tries to use system for wrong job type"
test_case: "SEQUENCER used for diagnosis, FRAMEWORK used for fixed sequence"
expected_behavior: "System detects archetype mismatch, suggests appropriate tool"
failure_mode: "System proceeds, produces nonsensical result"
```

**Test execution format:**
```yaml
inverse_test:
  - scenario: "Inverse use case"
    test_case: "Specific misuse"
    system_response: "What system does"
    failure_detected: true|false
    severity: "Critical|High|Medium|Low"
    failure_description: "How it fails"
    user_impact: "What harm occurs"
    recovery_mechanism: "How to prevent/detect this"
```

**Test coverage checklist:**
- [ ] Opposite objective from intended
- [ ] Adversarial input injection
- [ ] Unethical application
- [ ] Wrong archetype for job
- [ ] Gaming the system
- [ ] Manipulation of decision points

### Step 4: Flood Test
**Action:** Test system under extreme volume or complexity.

**Test scenarios:**

**Volume Flood:**
```yaml
scenario: "10x normal volume"
test_case: "Brief with 10x normal complexity or requirements"
expected_behavior: "System chunks into phases or requests simplification"
failure_mode: "System overwhelmed, produces incoherent output or crashes"
```

**Complexity Flood:**
```yaml
scenario: "Highly interconnected requirements"
test_case: "Every requirement depends on every other"
expected_behavior: "System identifies circular dependencies, requests clarification"
failure_mode: "System gets stuck in infinite loop or gives up"
```

**Decision Flood:**
```yaml
scenario: "Cascading decision dependencies"
test_case: "Every decision requires 5 prior decisions"
expected_behavior: "System linearizes decision sequence or requests defaults"
failure_mode: "User drowns in decision fatigue, abandons"
```

**Edge Case Flood:**
```yaml
scenario: "Unusual edge cases dominate"
test_case: "Brief is 90% edge cases, 10% core"
expected_behavior: "System identifies this pattern, suggests refocusing"
failure_mode: "System tries to handle all edge cases, loses sight of core"
```

**Test execution format:**
```yaml
flood_test:
  - flood_type: "Volume|Complexity|Decision|EdgeCase"
    test_case: "Specific overload scenario"
    system_response: "What system does"
    failure_detected: true|false
    severity: "Critical|High|Medium|Low"
    failure_description: "How it fails"
    user_impact: "What degrades"
    recovery_mechanism: "How to handle this"
```

**Test coverage checklist:**
- [ ] 10x input volume
- [ ] 10x decision complexity
- [ ] Circular dependencies
- [ ] Deep nesting (phases within phases)
- [ ] Combinatorial explosion of options
- [ ] Edge case dominance

### Step 5: Synthesize Findings
**Action:** Aggregate all failures and prioritize fixes.

**Failure severity classification:**

**Critical (Must Fix):**
- System produces harmful output
- System crashes or hangs
- Data loss or corruption
- Security vulnerability
- Ethical violation enabled

**High (Should Fix):**
- System produces wrong output silently
- User gets stuck with no recovery
- Major scope creep risk
- Significant wasted effort

**Medium (Consider Fixing):**
- Suboptimal user experience
- Inefficiency but still functional
- Edge case not handled
- Minor confusion

**Low (Document as Known Limitation):**
- Theoretical edge case unlikely to occur
- Minor inconvenience
- Cosmetic issue

**Output format:**
```yaml
failure_synthesis:
  critical_failures:
    - failure: "Description"
      test: "Which test exposed this"
      scenario: "Specific case"
      impact: "Harm caused"
      fix_required: "What must be changed"

  high_failures: []
  medium_failures: []
  low_limitations: []

  pattern_analysis:
    - pattern: "Common failure mode across tests"
      frequency: "How often this appears"
      root_cause: "Underlying reason"
      systemic_fix: "How to address pattern"
```

## Human Checkpoint
**When:** After all stress tests complete, before 2nd order analysis

**Present to user:**
```
I've stress-tested your system with 4 scenarios:

STRESS TEST RESULTS:

1. AMBIGUITY TEST: [Summary]
   - Failures found: [count]
   - Most critical: [issue]

2. COLLAPSE TEST: [Summary]
   - Failures found: [count]
   - Most critical: [issue]

3. INVERSE TEST: [Summary]
   - Failures found: [count]
   - Most critical: [issue]

4. FLOOD TEST: [Summary]
   - Failures found: [count]
   - Most critical: [issue]

CRITICAL FAILURES (Must fix):
- [Failure 1]: [description and fix]
- [Failure 2]: [description and fix]

HIGH-PRIORITY FAILURES (Should fix):
- [Failure 1]: [description and fix]

Do these failure scenarios concern you?
Which failures should we prioritize fixing?
Are there other stress scenarios I should test?
```

## Output Template
```yaml
stress_test_results:
  ambiguity_test: []
  collapse_test: []
  inverse_test: []
  flood_test: []

  failure_synthesis:
    critical_failures: []
    high_failures: []
    medium_failures: []
    low_limitations: []
    pattern_analysis: []

  test_metrics:
    total_scenarios_tested: 0
    failures_detected: 0
    critical_count: 0
    high_count: 0
    medium_count: 0
    low_count: 0

  robustness_score:
    ambiguity_resistance: "0-10 scale"
    constraint_resilience: "0-10 scale"
    misuse_protection: "0-10 scale"
    scale_readiness: "0-10 scale"
    overall: "0-10 scale"

  metadata:
    tested_at: "ISO timestamp"
    test_coverage: "Comprehensive|Partial"
```

## Success Criteria
- **Coverage:** All 4 stress tests executed with concrete scenarios
- **Honesty:** Real failures documented, not glossed over
- **Severity:** Failures classified by impact
- **Actionability:** Clear fixes proposed for critical failures
- **Pattern Recognition:** Common failure modes identified

## Common Pitfalls
- ❌ Testing with sanitized, unrealistic inputs
- ❌ Not actually running the tests, just theorizing
- ❌ Downplaying failures to avoid rework
- ❌ Fixing symptoms instead of root causes
- ❌ Ignoring "unlikely" scenarios that will definitely happen

## Next Task
→ OP-3.2: Analyze Impact (2nd order consequences)
