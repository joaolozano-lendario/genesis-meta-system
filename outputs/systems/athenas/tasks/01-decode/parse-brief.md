---
task-id: OP-1.1
name: Parse Brief
purpose: Extract structured components from user brief (objective, audience, constraints, context)
workflow-mode: sequential
inputs:
  - raw_user_brief: "Unstructured user request or problem statement"
outputs:
  - parsed_brief:
      objective: "What the user wants to achieve"
      audience: "Who will use/consume this"
      constraints: "Explicit limitations (time, budget, resources)"
      context: "Situational factors affecting the solution"
validation:
  - All four components are explicitly defined
  - No assumptions added beyond what user stated
  - Ambiguities flagged for clarification
---

# OP-1.1: Parse Brief

## Purpose
Transform unstructured user input into explicit, structured components that form the foundation for all subsequent operations.

## Process

### Step 1: Extract Objective
**Action:** Identify what the user wants to achieve, not how they think it should be done.

**Questions to answer:**
- What is the desired end state?
- What problem is being solved?
- What success looks like?

**Output format:**
```yaml
objective:
  what: "Clear statement of desired outcome"
  why: "Underlying motivation or goal"
  success_criteria: "Observable markers of achievement"
```

### Step 2: Identify Audience
**Action:** Define who will interact with, use, or be affected by the solution.

**Questions to answer:**
- Who is the primary user/consumer?
- What is their context and constraints?
- What are their capabilities and limitations?

**Output format:**
```yaml
audience:
  primary: "Main user group"
  secondary: "Other stakeholders"
  capabilities: "What they can do/understand"
  constraints: "What limits their interaction"
```

### Step 3: Catalog Constraints
**Action:** List all explicit limitations mentioned by the user.

**Categories:**
- Temporal: Deadlines, time windows, urgency
- Resource: Budget, tools, people available
- Technical: Platform, compatibility, dependencies
- Political: Organizational, regulatory, cultural

**Output format:**
```yaml
constraints:
  temporal: []
  resource: []
  technical: []
  political: []
```

### Step 4: Capture Context
**Action:** Extract situational factors that shape the solution space.

**Elements:**
- Current state: "Where things are now"
- History: "What's been tried before"
- Environment: "External forces at play"
- Unknowns: "What we don't know yet"

**Output format:**
```yaml
context:
  current_state: "Description of as-is situation"
  history: "Relevant past attempts or context"
  environment: "External forces and conditions"
  unknowns: "Flagged ambiguities requiring clarification"
```

## Human Checkpoint
**When:** After initial parsing, before moving to OP-1.2

**Present to user:**
```
I've parsed your brief into these components:

OBJECTIVE: [summary]
AUDIENCE: [summary]
CONSTRAINTS: [list]
CONTEXT: [summary]

AMBIGUITIES FLAGGED:
- [list of unclear elements]

Does this capture your request accurately?
Are there missing constraints or context I should know about?
```

## Output Template
```yaml
parsed_brief:
  objective:
    what: ""
    why: ""
    success_criteria: []

  audience:
    primary: ""
    secondary: []
    capabilities: []
    constraints: []

  constraints:
    temporal: []
    resource: []
    technical: []
    political: []

  context:
    current_state: ""
    history: ""
    environment: ""
    unknowns: []

  metadata:
    parsed_at: "ISO timestamp"
    parser_version: "ATHENAS v1.0"
    confidence: "high|medium|low"
```

## Success Criteria
- **Clarity:** All components are unambiguous and explicit
- **Completeness:** No critical information missing from original brief
- **Accuracy:** No hallucinated details or assumptions
- **Actionability:** Sufficient structure for next phase (JTBD identification)
- **Transparency:** Unknowns are clearly flagged, not hidden

## Common Pitfalls
- ❌ Inferring constraints not stated by user
- ❌ Conflating what user asked for with what they need
- ❌ Hiding ambiguities instead of flagging them
- ❌ Adding technical details prematurely
- ❌ Over-interpreting vague statements

## Next Task
→ OP-1.2: Identify JTBD (Jobs to be Done)
