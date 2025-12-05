---
task-id: OP-1.2
name: Identify JTBD
purpose: Uncover the real "Job to be Done" beyond the explicit request - what the user is truly hiring the solution to accomplish
workflow-mode: sequential
inputs:
  - parsed_brief: "Output from OP-1.1"
outputs:
  - jtbd_analysis:
      surface_request: "What user asked for"
      underlying_job: "What user actually needs"
      job_dimensions: "Functional, emotional, social aspects"
      alternatives: "What user might be using now"
validation:
  - Underlying job is distinct from surface request
  - Job dimensions address functional AND emotional needs
  - Alternatives identified show understanding of competitive landscape
---

# OP-1.2: Identify JTBD (Jobs to be Done)

## Purpose
Move beyond the surface request to identify the fundamental job the user is hiring this solution to accomplish. This prevents building the wrong thing right.

## Theoretical Foundation
**Jobs Theory (Clayton Christensen):**
- People don't buy products, they hire solutions to make progress
- The "job" includes functional, emotional, and social dimensions
- Understanding the job reveals the true success criteria

## Process

### Step 1: Distinguish Request from Job
**Action:** Separate what the user asked for (solution) from what they need (job).

**Analysis framework:**
```yaml
surface_request:
  what_they_asked_for: "Explicit request from brief"
  assumed_solution: "How they think it should work"

underlying_job:
  progress_sought: "What change or outcome do they want?"
  current_struggle: "What friction are they experiencing?"
  trigger_moment: "What causes them to seek this solution?"
```

**Heuristic:** If the user asks for "X", ask "Why do you need X?" 3 times to reach the job.

### Step 2: Map Job Dimensions
**Action:** Identify functional, emotional, and social aspects of the job.

**Functional Dimension:**
- What practical task needs to be accomplished?
- What output or capability is required?
- What constraints must be satisfied?

**Emotional Dimension:**
- How does the user want to feel during/after?
- What anxieties or frustrations exist now?
- What aspirational outcome do they seek?

**Social Dimension:**
- How does this affect their status or relationships?
- What will others think or say?
- What identity are they expressing?

**Output format:**
```yaml
job_dimensions:
  functional:
    task: ""
    outcome: ""
    constraints: []

  emotional:
    desired_feelings: []
    anxieties: []
    aspirations: ""

  social:
    status_impact: ""
    relationship_effects: []
    identity_expression: ""
```

### Step 3: Identify Current Alternatives
**Action:** Discover what the user is using now to accomplish this job (including non-consumption).

**Questions to answer:**
- What are they doing today?
- Why is the current solution inadequate?
- What switching costs exist?
- What would prevent them from adopting a new solution?

**Output format:**
```yaml
alternatives:
  current_solution: "What they use now (may be 'nothing')"
  inadequacies: "Why current solution fails"
  switching_costs: "Barriers to change"
  non_adoption_risks: "Why they might not use new solution"
```

### Step 4: Synthesize Job Statement
**Action:** Craft a clear, actionable job statement that guides solution design.

**Template:**
"When [situation], I want to [motivation], so I can [expected outcome]."

**Example:**
- Request: "I need a project management tool"
- Job: "When coordinating distributed teams, I want to maintain shared context without status meetings, so I can deliver on time while respecting everyone's focus time"

**Output format:**
```yaml
job_statement:
  when: "Triggering situation or context"
  i_want_to: "Motivation or desire"
  so_i_can: "Expected outcome or progress"
```

## Human Checkpoint
**When:** After JTBD analysis, before archetype selection

**Present to user:**
```
Based on your brief, I believe the real job is:

SURFACE REQUEST: [what they asked for]
UNDERLYING JOB: [job statement]

JOB DIMENSIONS:
- Functional: [summary]
- Emotional: [summary]
- Social: [summary]

CURRENT ALTERNATIVES: [what they use now]
WHY INADEQUATE: [key gaps]

Does this capture what you're truly trying to accomplish?
Are there other dimensions I'm missing?
```

**Elicit:** User confirmation or correction of the underlying job

## Output Template
```yaml
jtbd_analysis:
  surface_request:
    what_asked_for: ""
    assumed_solution: ""

  underlying_job:
    progress_sought: ""
    current_struggle: ""
    trigger_moment: ""

  job_dimensions:
    functional:
      task: ""
      outcome: ""
      constraints: []
    emotional:
      desired_feelings: []
      anxieties: []
      aspirations: ""
    social:
      status_impact: ""
      relationship_effects: []
      identity_expression: ""

  alternatives:
    current_solution: ""
    inadequacies: []
    switching_costs: []
    non_adoption_risks: []

  job_statement:
    when: ""
    i_want_to: ""
    so_i_can: ""

  metadata:
    confidence: "high|medium|low"
    validation_needed: []
```

## Success Criteria
- **Insight:** Job reveals something not obvious from surface request
- **Specificity:** Job dimensions are concrete, not generic
- **Actionability:** Job statement guides solution selection
- **Resonance:** User confirms "yes, that's exactly it"
- **Completeness:** Functional, emotional, and social aspects identified

## Common Pitfalls
- ❌ Accepting the surface request as the job
- ❌ Ignoring emotional and social dimensions
- ❌ Generic job statements that could apply to anything
- ❌ Failing to identify current alternatives
- ❌ Not validating job understanding with user

## Next Task
→ OP-1.3: Select Archetype
