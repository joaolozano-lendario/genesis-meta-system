---
task-id: OP-2.1
name: Instantiate Archetype
purpose: Transform abstract archetype pattern into concrete, contextualized structure tailored to the specific job
workflow-mode: sequential
inputs:
  - archetype_selection: "Output from OP-1.3"
  - scope_definition: "Output from OP-1.4"
  - jtbd_analysis: "Output from OP-1.2"
outputs:
  - instantiated_archetype:
      concrete_structure: "Pattern applied to specific context"
      named_phases: "Archetype phases with domain-specific names"
      key_components: "Main elements of the instantiated pattern"
      composition_details: "How multiple archetypes integrate if applicable"
validation:
  - Structure preserves archetype physics
  - Names are domain-specific, not generic
  - All scope requirements mapped to structure
---

# OP-2.1: Instantiate Archetype

## Purpose
Transform the selected archetype from abstract pattern into concrete, contextual structure. Replace generic pattern names with domain-specific language that resonates with the user's world.

## Process

### Step 1: Map Scope to Archetype Structure
**Action:** Align scope elements (from OP-1.4) with archetype components.

**For each archetype, map:**
- Core capabilities → Pattern phases/stages
- Required features → Pattern operations
- Supported scenarios → Pattern variations

**Mapping template:**
```yaml
scope_to_structure_mapping:
  - scope_element: "Capability or feature from scope"
    archetype_component: "Which part of pattern this maps to"
    rationale: "Why this mapping makes sense"
```

**Example (SEQUENCER):**
```yaml
scope_element: "User completes profile setup"
archetype_component: "Phase 3: Information Collection"
rationale: "Sequential step that must happen before access granted"
```

### Step 2: Name Phases with Domain Language
**Action:** Replace generic archetype terminology with domain-specific names that users recognize.

**Generic vs Specific:**
- ❌ Generic: "Phase 1, Phase 2, Phase 3"
- ✅ Specific: "Discovery, Planning, Execution"

- ❌ Generic: "Input, Process, Output"
- ✅ Specific: "Symptoms, Diagnosis, Treatment"

**Naming principles:**
- Use verbs from user's domain
- Match user's existing mental models
- Avoid jargon unless user uses it
- Make progression obvious

**Output format:**
```yaml
named_phases:
  - phase_id: "P1"
    archetype_name: "Generic pattern name"
    contextualized_name: "Domain-specific name"
    user_facing_label: "What user sees"
    rationale: "Why this name fits"
```

### Step 3: Define Phase Components
**Action:** For each phase, specify the concrete components needed.

**For each phase, define:**

**Inputs:**
- What information/resources/state required to enter this phase
- Where these inputs come from
- Validation criteria for inputs

**Operations:**
- What actually happens in this phase
- Key decisions or transformations
- Tools or capabilities used

**Outputs:**
- What gets produced or changed
- Success criteria for phase completion
- What enables the next phase

**Constraints:**
- Time limits or deadlines
- Resource restrictions
- Quality requirements

**Output format:**
```yaml
phase_details:
  - phase: "Phase name"
    inputs:
      - input: "Required input"
        source: "Where it comes from"
        validation: "How to verify it's sufficient"

    operations:
      - operation: "What happens"
        method: "How it's accomplished"
        decisions: "Key decision points"

    outputs:
      - output: "What's produced"
        criteria: "Success criteria"
        next_phase_enabler: "How this enables next step"

    constraints:
      - constraint: "Limitation or requirement"
        impact: "What happens if violated"
```

### Step 4: Design Phase Transitions
**Action:** Specify how the system moves from one phase to the next.

**Transition types:**

**Sequential (SEQUENCER):**
- Trigger: Output criteria met
- Validation: All required outputs present
- Lock: Previous phase cannot be revisited

**Conditional (DIAGNOSTIC):**
- Trigger: Decision point outcome
- Validation: Decision criteria evaluated
- Routing: Branch to appropriate next phase

**Parallel (ORCHESTRATOR):**
- Trigger: Synchronization point reached
- Validation: All parallel streams complete
- Merge: Combine outputs from parallel paths

**Iterative (OPTIMIZER):**
- Trigger: Evaluation below threshold
- Validation: Iteration budget not exhausted
- Loop: Return to earlier phase with new inputs

**Output format:**
```yaml
transitions:
  - from_phase: "Source phase"
    to_phase: "Destination phase"
    trigger: "What causes transition"
    validation: "How to verify transition is valid"
    mechanics: "How transition is executed"
    rollback: "How to undo if needed"
```

### Step 5: Handle Archetype Composition
**Action:** If multiple archetypes are composed (from OP-1.3), design integration points.

**Composition patterns:**

**Sequential Composition:**
```yaml
pattern: "Archetype A → Archetype B"
integration: "Output of A becomes input of B"
example: "DIAGNOSTIC (find issue) → SEQUENCER (fix issue)"
```

**Nested Composition:**
```yaml
pattern: "Archetype A contains instances of Archetype B"
integration: "Each phase of A is itself an instance of B"
example: "ORCHESTRATOR with SEQUENCER steps for each workstream"
```

**Parallel Composition:**
```yaml
pattern: "Archetype A || Archetype B (simultaneous)"
integration: "Independent operation with merge points"
example: "OPTIMIZER (improve performance) || NAVIGATOR (adapt strategy)"
```

**Conditional Composition:**
```yaml
pattern: "If X then Archetype A, else Archetype B"
integration: "Decision logic routes to appropriate archetype"
example: "If expert: FRAMEWORK, if novice: SEQUENCER"
```

**Output format:**
```yaml
composition:
  primary_archetype: "Main pattern"
  composed_archetypes:
    - archetype: "Additional pattern"
      composition_type: "Sequential|Nested|Parallel|Conditional"
      integration_points:
        - point: "Where patterns connect"
          mechanism: "How they integrate"
          data_flow: "What passes between them"
```

## Output Template
```yaml
instantiated_archetype:
  archetype_basis:
    pattern: "Original archetype name"
    physics: "Core pattern physics"

  concrete_structure:
    domain: "User's domain context"
    contextualized_pattern_name: "Domain-specific pattern name"

  named_phases:
    - phase_id: ""
      archetype_name: ""
      contextualized_name: ""
      user_facing_label: ""
      rationale: ""

  phase_details:
    - phase: ""
      inputs: []
      operations: []
      outputs: []
      constraints: []

  transitions:
    - from_phase: ""
      to_phase: ""
      trigger: ""
      validation: ""
      mechanics: ""
      rollback: ""

  composition:
    primary_archetype: ""
    composed_archetypes: []

  structure_validation:
    archetype_physics_preserved: true|false
    scope_coverage_complete: true|false
    domain_language_used: true|false

  metadata:
    instantiated_at: "ISO timestamp"
    pattern_fidelity: "high|medium|low"
```

## Success Criteria
- **Physics preservation:** Core pattern structure intact
- **Domain alignment:** Names and language match user's world
- **Scope coverage:** All in-scope items mapped to structure
- **Clarity:** User recognizes the flow immediately
- **Actionability:** Structure is concrete enough to build from

## Common Pitfalls
- ❌ Using generic archetype names instead of domain-specific terms
- ❌ Violating archetype physics to force-fit scope
- ❌ Leaving phases abstract instead of concrete
- ❌ Ignoring transition mechanics
- ❌ Composition without clear integration points

## Examples by Archetype

### SEQUENCER Example: "User Onboarding"
```yaml
named_phases:
  - P1: "Account Creation" (not "Input Phase")
  - P2: "Profile Setup" (not "Processing Phase")
  - P3: "Guided Tour" (not "Orientation Phase")
  - P4: "First Action" (not "Activation Phase")
```

### DIAGNOSTIC Example: "Technical Troubleshooting"
```yaml
named_phases:
  - P1: "Symptom Collection" (not "Data Gathering")
  - P2: "Problem Classification" (not "Analysis")
  - P3: "Root Cause Identification" (not "Diagnosis")
  - P4: "Solution Recommendation" (not "Output")
```

### FRAMEWORK Example: "Strategic Planning"
```yaml
named_phases:
  - P1: "Context Setting" (not "Initialization")
  - P2: "Constraint Definition" (not "Boundary Setting")
  - P3: "Option Generation" (not "Exploration")
  - P4: "Decision Making" (not "Selection")
```

## Next Task
→ OP-2.2: Design Flow
