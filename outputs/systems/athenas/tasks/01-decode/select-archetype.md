---
task-id: OP-1.3
name: Select Archetype
purpose: Choose the appropriate archetype(s) from the 9 ATHENAS patterns based on problem physics and job characteristics
workflow-mode: sequential
inputs:
  - jtbd_analysis: "Output from OP-1.2"
  - parsed_brief: "Output from OP-1.1"
outputs:
  - archetype_selection:
      primary_archetype: "Best fit from 9 options"
      rationale: "Why this archetype matches the job"
      composition_candidates: "Other archetypes to blend if needed"
      anti_patterns: "Archetypes explicitly rejected and why"
validation:
  - Primary archetype aligns with job dimensions
  - Rationale references problem physics, not just keywords
  - Anti-patterns documented to prevent future confusion
---

# OP-1.3: Select Archetype

## Purpose
Match the identified job to the most appropriate archetype(s) from ATHENAS's 9 fundamental patterns, based on the underlying physics of the problem.

## The 9 ATHENAS Archetypes

### 1. SEQUENCER (Linear Transformation)
**Physics:** A→B→C progression where order matters
**When to use:** Clear start/end states, dependencies between steps
**Example jobs:** Onboarding, manufacturing processes, skill building
**Key constraint:** Non-reversible sequence

### 2. FRAMEWORK (Bounded Exploration)
**Physics:** Constrained space with internal degrees of freedom
**When to use:** Creative work within guardrails, structured flexibility
**Example jobs:** Design systems, decision frameworks, strategic planning
**Key constraint:** Balance between structure and freedom

### 3. DIAGNOSTIC (Conditional Branching)
**Physics:** Decision tree based on observable symptoms
**When to use:** Troubleshooting, classification, triage
**Example jobs:** Technical support, medical diagnosis, root cause analysis
**Key constraint:** Exhaustive and mutually exclusive branches

### 4. ORCHESTRATOR (Parallel Coordination)
**Physics:** Multiple concurrent streams with synchronization points
**When to use:** Multi-stakeholder processes, distributed systems
**Example jobs:** Project management, event planning, supply chain
**Key constraint:** Managing dependencies and handoffs

### 5. COMPILER (Synthesis from Components)
**Physics:** Modular parts assembled into coherent whole
**When to use:** Building from reusable components, configuration
**Example jobs:** Report generation, product configuration, content assembly
**Key constraint:** Interface compatibility between modules

### 6. OPTIMIZER (Iterative Refinement)
**Physics:** Feedback loop converging toward target state
**When to use:** Performance improvement, calibration, tuning
**Example jobs:** SEO, algorithm training, process improvement
**Key constraint:** Clear metric to optimize against

### 7. NAVIGATOR (Adaptive Pathfinding)
**Physics:** Dynamic routing through changing landscape
**When to use:** Uncertain environments, real-time adaptation
**Example jobs:** Career planning, research, strategic pivots
**Key constraint:** Continuous environment sensing

### 8. FILTER (Progressive Refinement)
**Physics:** Successive filters reducing possibility space
**When to use:** Selection from large set, noise reduction
**Example jobs:** Hiring, product selection, data cleaning
**Key constraint:** Avoiding false negatives in filtering

### 9. AMPLIFIER (Force Multiplication)
**Physics:** Leverage point that amplifies input effort
**When to use:** Scaling impact, automation, platform effects
**Example jobs:** Teaching, tool building, community building
**Key constraint:** Identifying the leverage point

## Selection Process

### Step 1: Map Job to Problem Physics
**Action:** Identify the fundamental physics of the job, not surface characteristics.

**Analysis framework:**
```yaml
problem_physics:
  structure: "Linear vs branching vs parallel vs cyclical?"
  dependencies: "Sequential vs independent vs conditional?"
  environment: "Static vs dynamic vs adversarial?"
  goal_nature: "Fixed target vs optimization vs exploration?"
  scale_pattern: "Additive vs multiplicative vs network effects?"
```

**Heuristic:** Focus on verbs in the job statement:
- "Transform" → SEQUENCER
- "Choose within" → FRAMEWORK
- "Figure out what's wrong" → DIAGNOSTIC
- "Coordinate" → ORCHESTRATOR
- "Build from parts" → COMPILER
- "Improve" → OPTIMIZER
- "Navigate uncertainty" → NAVIGATOR
- "Select from many" → FILTER
- "Multiply impact" → AMPLIFIER

### Step 2: Score Archetype Fit
**Action:** Rate each archetype on fit with job dimensions.

**Scoring rubric:**
```yaml
archetype_score:
  functional_fit: "Does physics match functional job? (0-3)"
  emotional_fit: "Does pattern address emotional needs? (0-3)"
  social_fit: "Does pattern support social dimension? (0-3)"
  constraint_compatibility: "Can pattern satisfy constraints? (0-3)"

  total_score: "Sum (0-12)"
```

**Scoring guide:**
- 0 = Misaligned or counterproductive
- 1 = Partial fit but significant gaps
- 2 = Good fit with minor adaptations needed
- 3 = Natural fit, pattern made for this job

### Step 3: Document Rationale
**Action:** Explain why the selected archetype is the best match.

**Required elements:**
- Physics alignment: How problem structure matches archetype
- Job dimension support: How pattern addresses functional/emotional/social needs
- Constraint satisfaction: How pattern operates within stated constraints
- Alternative consideration: Why other archetypes were rejected

**Output format:**
```yaml
rationale:
  physics_alignment: "Explanation of structural match"
  functional_support: "How pattern delivers functional job"
  emotional_support: "How pattern addresses anxieties/desires"
  social_support: "How pattern enables social dimension"
  constraint_satisfaction: "How pattern respects constraints"
```

### Step 4: Consider Composition
**Action:** Identify if multiple archetypes should be blended.

**Composition patterns:**
- Sequential: One archetype feeds into another (DIAGNOSTIC → SEQUENCER)
- Nested: One archetype contains instances of another (ORCHESTRATOR with SEQUENCER steps)
- Parallel: Multiple archetypes operating simultaneously (OPTIMIZER + NAVIGATOR)
- Conditional: Different archetypes for different contexts (FRAMEWORK or DIAGNOSTIC based on expertise)

**Output format:**
```yaml
composition:
  primary: "Main archetype"
  secondary: []
  composition_pattern: "How archetypes relate"
  integration_points: "Where archetypes connect"
```

### Step 5: Document Anti-Patterns
**Action:** Explicitly reject archetypes that would be wrong for this job.

**Why this matters:** Prevents future confusion or drift toward inappropriate patterns.

**Output format:**
```yaml
anti_patterns:
  - archetype: "Rejected pattern name"
    reason: "Why this would be wrong"
    risk: "What goes wrong if used"
```

## Human Checkpoint
**When:** After archetype selection, before instantiation

**Present to user:**
```
Based on the job analysis, I recommend:

PRIMARY ARCHETYPE: [name]
PATTERN PHYSICS: [description]

WHY THIS FITS:
- Functional: [alignment]
- Emotional: [alignment]
- Social: [alignment]

COMPOSITION: [if applicable]

EXPLICITLY REJECTED:
- [Anti-pattern 1]: [reason]
- [Anti-pattern 2]: [reason]

Does this structural approach make sense for your situation?
```

## Output Template
```yaml
archetype_selection:
  primary_archetype:
    name: ""
    pattern_physics: ""
    score:
      functional_fit: 0
      emotional_fit: 0
      social_fit: 0
      constraint_compatibility: 0
      total: 0

  rationale:
    physics_alignment: ""
    functional_support: ""
    emotional_support: ""
    social_support: ""
    constraint_satisfaction: ""

  composition:
    primary: ""
    secondary: []
    composition_pattern: ""
    integration_points: []

  anti_patterns:
    - archetype: ""
      reason: ""
      risk: ""

  metadata:
    confidence: "high|medium|low"
    alternative_archetypes_considered: []
```

## Success Criteria
- **Physics match:** Archetype structure aligns with problem structure
- **Job coverage:** Pattern addresses all three job dimensions
- **Constraint respect:** Pattern operates within stated constraints
- **Clarity:** Rationale is specific, not generic matching
- **Future-proofing:** Anti-patterns documented to prevent drift

## Common Pitfalls
- ❌ Selecting based on keyword matching instead of physics
- ❌ Ignoring emotional/social dimensions in selection
- ❌ Defaulting to familiar patterns (SEQUENCER bias)
- ❌ Not documenting why other archetypes were rejected
- ❌ Forcing single archetype when composition is needed

## Next Task
→ OP-1.4: Define Scope
