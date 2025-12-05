---
task-id: OP-2.2
name: Design Flow
purpose: Create navigable flow of phases and steps with clear progression, decision points, and user waypoints
workflow-mode: sequential
inputs:
  - instantiated_archetype: "Output from OP-2.1"
  - jtbd_analysis: "Output from OP-1.2"
outputs:
  - flow_design:
      navigation_structure: "How user moves through system"
      waypoints: "Progress markers and orientation points"
      decision_points: "Where user makes choices"
      feedback_loops: "How user knows they're on track"
validation:
  - User can always answer "where am I?" and "what's next?"
  - Decision points have clear criteria and consequences
  - Flow supports both linear progression and backtracking where appropriate
---

# OP-2.2: Design Flow

## Purpose
Transform the instantiated archetype structure into a navigable experience where users always know where they are, where they're going, and what to do next.

## Principles

### Principle 1: Constant Orientation
**"Where am I?"**
Users should never be lost. Every state must provide clear context about position in the overall journey.

### Principle 2: Clear Progression
**"What's next?"**
Next action should be obvious at every step. No guessing required.

### Principle 3: Visible Progress
**"How far have I come? How far to go?"**
Progress must be visible and motivating. Avoid infinite treadmills.

### Principle 4: Controlled Flexibility
**"Can I go back? Skip ahead? Change my mind?"**
Match navigation freedom to archetype physics and user competence.

## Process

### Step 1: Design Navigation Structure
**Action:** Define how users move through phases and steps.

**Navigation patterns by archetype:**

**SEQUENCER (Linear):**
```yaml
navigation:
  pattern: "Sequential with forward-only progression"
  structure:
    - current_step: "Where user is now"
    - completed_steps: "Steps behind (locked)"
    - next_step: "Immediate next action"
    - remaining_steps: "Path ahead (visible but not accessible)"
  controls:
    - "Next" (when step complete)
    - "View Progress" (see overall position)
  restrictions:
    - No skipping ahead
    - No going back (or limited backtracking)
```

**FRAMEWORK (Bounded Exploration):**
```yaml
navigation:
  pattern: "Free movement within constraints"
  structure:
    - current_zone: "Where user is exploring"
    - available_zones: "Where user can go"
    - boundaries: "What's off-limits"
    - completed_requirements: "What user has satisfied"
  controls:
    - "Explore" (free navigation)
    - "Check Requirements" (validation)
    - "Submit" (when ready)
  restrictions:
    - Must satisfy boundary rules
    - Must meet minimum requirements to exit
```

**DIAGNOSTIC (Conditional Branching):**
```yaml
navigation:
  pattern: "Decision-driven branching"
  structure:
    - current_node: "Where user is in decision tree"
    - path_taken: "Decisions made so far"
    - available_branches: "Next decision options"
    - terminal_nodes: "Possible outcomes"
  controls:
    - "Answer Question" (branch)
    - "Review Path" (see decisions)
    - "Start Over" (reset)
  restrictions:
    - Must answer to proceed
    - Path determined by answers
```

**Output format:**
```yaml
navigation_structure:
  pattern: "High-level navigation pattern"

  state_model:
    - state: "Possible system state"
      user_location: "Where user sees themselves"
      available_actions: []
      next_states: []

  controls:
    - control: "Navigation element"
      action: "What it does"
      availability: "When it's available"

  restrictions:
    - restriction: "Navigation limit"
      rationale: "Why this limit exists"
      exception: "When limit can be overridden"
```

### Step 2: Define Waypoints
**Action:** Create progress markers that provide orientation and motivation.

**Waypoint types:**

**Progress Waypoints:**
```yaml
type: "Progress Marker"
purpose: "Show how far user has come"
examples:
  - "Step 3 of 7"
  - "Profile 60% complete"
  - "2 questions remaining"
```

**Milestone Waypoints:**
```yaml
type: "Milestone Achievement"
purpose: "Celebrate meaningful progress"
examples:
  - "Foundation phase complete!"
  - "You've diagnosed the issue"
  - "Core setup finished"
```

**Orientation Waypoints:**
```yaml
type: "Context Reminder"
purpose: "Re-establish where user is and why"
examples:
  - "You're in the Planning phase, defining your strategy"
  - "We're now testing your hardware configuration"
  - "Final review before submission"
```

**Decision Waypoints:**
```yaml
type: "Choice Point"
purpose: "Mark significant decision moments"
examples:
  - "Choose your approach: Fast vs Thorough"
  - "This will determine your next 3 steps"
  - "Point of no return: confirm to proceed"
```

**Output format:**
```yaml
waypoints:
  - waypoint_id: "W1"
    type: "Progress|Milestone|Orientation|Decision"
    location: "Where in flow this appears"
    trigger: "What causes this to display"
    content:
      message: "What user sees"
      context: "Additional orientation info"
      visual: "How it's displayed"
    impact:
      orientation: "How this helps user know where they are"
      motivation: "How this encourages forward progress"
```

### Step 3: Design Decision Points
**Action:** Specify where users make choices and how those choices affect flow.

**For each decision point:**

**Decision Setup:**
```yaml
decision_point:
  location: "Where in flow"
  trigger: "What causes decision to be required"
  stakes: "What's affected by this choice"
```

**Decision Options:**
```yaml
options:
  - option: "Choice available to user"
    description: "What this choice means"
    consequences: "What happens if user chooses this"
    next_state: "Where this leads"
```

**Decision Criteria:**
```yaml
criteria:
  - factor: "What should user consider"
    guidance: "How to think about this factor"
    trade_offs: "What's gained vs lost"
```

**Decision Support:**
```yaml
support:
  information_provided: "What user knows to decide"
  recommendations: "Guidance if user is stuck"
  reversibility: "Can this decision be changed later?"
```

**Output format:**
```yaml
decision_points:
  - decision_id: "D1"
    location: "Where in flow"
    trigger: "What causes this decision"
    stakes: "Impact of decision"

    options:
      - option: ""
        description: ""
        consequences: ""
        next_state: ""

    criteria:
      - factor: ""
        guidance: ""
        trade_offs: ""

    support:
      information_provided: []
      recommendations: []
      reversibility: "yes|no|conditional"

    validation:
      - check: "Validation to prevent bad choice"
        message: "Warning if check fails"
```

### Step 4: Design Feedback Loops
**Action:** Specify how users know they're on track vs off track.

**Feedback types:**

**Immediate Feedback:**
```yaml
type: "Real-time validation"
timing: "During action"
examples:
  - "Inline validation as user types"
  - "Button enables when requirements met"
  - "Visual indicator of completeness"
```

**Step Feedback:**
```yaml
type: "Step completion confirmation"
timing: "End of step"
examples:
  - "Checkmark when step complete"
  - "Summary of what was accomplished"
  - "Preview of next step"
```

**Phase Feedback:**
```yaml
type: "Phase completion review"
timing: "End of phase"
examples:
  - "Phase summary with key outcomes"
  - "Readiness check for next phase"
  - "Option to review or continue"
```

**Corrective Feedback:**
```yaml
type: "Course correction"
timing: "When user is off track"
examples:
  - "You seem stuck, here's help"
  - "This doesn't meet requirements because..."
  - "Consider revising X before proceeding"
```

**Output format:**
```yaml
feedback_loops:
  - feedback_id: "F1"
    type: "Immediate|Step|Phase|Corrective"
    trigger: "What causes feedback to appear"

    content:
      message: "What user receives"
      severity: "Info|Success|Warning|Error"
      actionability: "What user can do in response"

    timing:
      when: "When feedback is delivered"
      persistence: "How long it stays visible"

    impact:
      orientation: "How this helps user know status"
      correction: "How this helps user get back on track"
```

### Step 5: Design Flow Visualization
**Action:** Create a visual representation of the flow for documentation and user preview.

**Visualization elements:**
- Phases as major zones
- Steps within phases
- Decision points as branch nodes
- Waypoints as markers
- Feedback loops as circuits
- Alternative paths as parallel tracks

**Output format:**
```yaml
flow_visualization:
  diagram_type: "Linear|Branching|Circular|Matrix"

  visual_elements:
    phases:
      - phase: "Phase name"
        visual_treatment: "How it's shown"
        position: "Where in diagram"

    steps:
      - step: "Step name"
        parent_phase: "Which phase"
        position: "Order within phase"

    decision_points:
      - decision: "Decision ID"
        position: "Where in flow"
        branches: "How branches are shown"

    waypoints:
      - waypoint: "Waypoint ID"
        position: "Where in flow"
        icon: "Visual indicator"

  user_facing_version:
    simplification: "How to show to end user"
    progressive_disclosure: "How much detail at each level"
```

## Human Checkpoint
**When:** After flow design, before engineering decisions

**Present to user:**
```
Here's how users will navigate through the system:

NAVIGATION PATTERN: [description]

FLOW OVERVIEW:
[Phase 1] → [Phase 2] → [Phase 3]
  ↓           ↓           ↓
[Steps]    [Steps]    [Steps]

KEY WAYPOINTS:
- [Waypoint 1]: [purpose]
- [Waypoint 2]: [purpose]

DECISION POINTS:
- [Decision 1]: [stakes and options]

FEEDBACK:
- Users will know they're on track when: [feedback description]

WALKTHROUGH:
Let me show you the user journey from start to finish...
[Narrative walkthrough of typical flow]

Does this flow make sense?
Where do you anticipate users getting stuck?
```

## Output Template
```yaml
flow_design:
  navigation_structure:
    pattern: ""
    state_model: []
    controls: []
    restrictions: []

  waypoints: []

  decision_points: []

  feedback_loops: []

  flow_visualization:
    diagram_type: ""
    visual_elements: {}
    user_facing_version: {}

  user_journey:
    happy_path: "Typical successful flow"
    edge_cases: "How flow handles edge cases"
    error_recovery: "How user recovers from errors"

  metadata:
    flow_complexity: "Simple|Moderate|Complex"
    estimated_duration: "Time for typical user"
    cognitive_load: "Low|Medium|High"
```

## Success Criteria
- **Orientation:** User can always answer "where am I?"
- **Clarity:** User can always answer "what's next?"
- **Progress:** User can always answer "how far to go?"
- **Recovery:** User can get unstuck without external help
- **Completion:** Clear path from start to successful finish

## Common Pitfalls
- ❌ Too many decision points (analysis paralysis)
- ❌ No progress indicators (infinite treadmill feeling)
- ❌ Unclear waypoints (user gets lost)
- ❌ No backtracking when appropriate (frustration)
- ❌ Feedback too late (user already off course)

## Next Task
→ OP-2.3: Engineer Decisions
