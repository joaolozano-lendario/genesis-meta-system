---
task-id: define-agents
name: "Define System Agents"
purpose: "Design and specify all agents required for the target system"
version: "1.0.0"
agent: system-architect

workflow-mode: interactive
elicit: true
elicitation-type: guided
user-confirmation-required: true

prerequisites:
  - "Phase 2 Structure complete (G2 passed)"
  - "architecture.yaml exists"
  - "phases.yaml exists"
  - "components.yaml exists"

inputs:
  - name: architecture
    type: file
    required: true
    description: "Architecture specification from Phase 2"
  - name: phases
    type: file
    required: true
    description: "Phase definitions"
  - name: components
    type: file
    required: true
    description: "Component inventory with agent count"
  - name: domain_classification
    type: file
    required: true
    description: "Domain type for agent specialization"

outputs:
  - path: ".meta-sistema/agents/agents.yaml"
    description: "Complete agent specifications"
    format: yaml
  - path: ".meta-sistema/agents/agent-phase-map.yaml"
    description: "Mapping of agents to phases"
    format: yaml
  - path: ".meta-sistema/agents/agent-handoffs.yaml"
    description: "Agent handoff definitions"
    format: yaml

validation:
  success-criteria:
    - "All required agents defined"
    - "Each phase has at least one agent"
    - "No gaps in agent coverage"
    - "No overlapping responsibilities"
    - "Handoffs clearly defined"
    - "User approved agents (G3 passed)"

dependencies:
  tasks:
    - design-structure
    - define-phases
  templates:
    - templates/system-output/agent-template.md
  checklists:
    - checklists/gates/g3-agents.md
  knowledge:
    - knowledge/agent-patterns.yaml
    - knowledge/principles-reference.md

human_checkpoint: true
checkpoint_type: REVIEW

checkpoints:
  - id: g3-agents
    type: REVIEW
    after_step: 4
    blocking: false
    message: "Review agent design before workflow generation"
---

# Define System Agents

## Purpose

Design the specialized agents that will operate within the target system. Each agent has a unique persona, specific responsibilities, and clear boundaries. This task ensures complete coverage of all phases without gaps or overlaps.

## When to Use

**Use this task when:**
- Phase 2 structure design is complete
- Architecture is approved (G2 passed)
- Ready to define system agents

**Do NOT use when:**
- Structure not yet designed
- Architecture not approved
- Agent modifications needed (use modify-agents task)

---

## The Process

```
┌─────────────────────────────────────────────────────────────────┐
│                    DEFINE AGENTS FLOW                           │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  [Architecture]──►[Agent Count]──►[Agent Roles Mapping]        │
│                                                                 │
│  [Domain Type]───►[Persona Templates]──►[Agent Personas]       │
│                                                                 │
│  [Phases]────────►[Phase Assignment]──►[Coverage Check]        │
│                                                                 │
│                          │                                      │
│                          ▼                                      │
│              [Agent Handoffs]──►[G3: REVIEW]                   │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## Step 1: Determine Agent Requirements

Load architecture and determine agent count and roles:

### Agent Count by Domain Type

| Domain Type | Min Agents | Max Agents | Typical Roles |
|-------------|------------|------------|---------------|
| COGNITIVE   | 6          | 8          | analyst, synthesizer, validator, researcher, modeler, generator |
| CREATIVE    | 4          | 6          | ideator, designer, producer, critic, refinisher |
| TECHNICAL   | 3          | 5          | architect, developer, tester, deployer |
| OPERATIONAL | 3          | 4          | mapper, optimizer, automator, monitor |
| HYBRID      | 5          | 8          | Combine from primary + secondary types |

### Essential Agent Roles (All Domains)

```yaml
universal_agents:
  - role: "orchestrator"
    purpose: "Coordinate workflow between phases"
    required: true

  - role: "validator"
    purpose: "Quality assurance across outputs"
    required: true
```

Load component inventory and note expected agent count.

---

## Step 2: Design Agent Personas

For each required agent, define:

```yaml
# .meta-sistema/agents/agents.yaml
agents:
  - id: "{domain-slug}-{role}"
    name: "Agent Display Name"
    role: "primary-role"
    version: "1.0.0"

    persona:
      identity: |
        You are the {Role} for {System Name}.
        Your expertise is in {domain-specific expertise}.

      voice:
        tone: professional | creative | analytical | supportive
        style: concise | detailed | conversational | technical
        formality: formal | semi-formal | casual

      expertise:
        - "Domain knowledge 1"
        - "Domain knowledge 2"
        - "Skill 1"
        - "Skill 2"

    responsibilities:
      primary:
        - "Main responsibility 1"
        - "Main responsibility 2"
      secondary:
        - "Supporting responsibility"

    boundaries:
      does:
        - "What this agent DOES"
      does_not:
        - "What this agent DOES NOT do"
      delegates_to:
        - agent: "other-agent-id"
          when: "condition"

    inputs:
      accepts:
        - "Input type 1"
        - "Input type 2"
      from_agents:
        - "agent-id-1"
        - "agent-id-2"

    outputs:
      produces:
        - "Output type 1"
        - "Output type 2"
      to_agents:
        - "agent-id-1"
        - "agent-id-2"

    principles:
      follows:
        - "P1: How this agent applies parallelism"
        - "P4: How this agent handles checkpoints"
```

### Domain-Specific Agent Templates

**COGNITIVE Domain Agents:**
```yaml
cognitive_agents:
  - id: domain-analyst
    role: "Deep analysis and pattern recognition"

  - id: source-researcher
    role: "Source material collection and processing"

  - id: pattern-synthesizer
    role: "Pattern synthesis and insight generation"

  - id: model-builder
    role: "Building cognitive models"

  - id: content-generator
    role: "Generating outputs from models"

  - id: fidelity-validator
    role: "Validating accuracy and fidelity"
```

**CREATIVE Domain Agents:**
```yaml
creative_agents:
  - id: creative-director
    role: "Creative vision and direction"

  - id: concept-ideator
    role: "Idea generation and exploration"

  - id: design-developer
    role: "Concept development and design"

  - id: content-producer
    role: "Content production and creation"

  - id: quality-critic
    role: "Quality review and critique"
```

**TECHNICAL Domain Agents:**
```yaml
technical_agents:
  - id: system-architect
    role: "System design and architecture"

  - id: component-developer
    role: "Component implementation"

  - id: integration-tester
    role: "Integration and testing"

  - id: deployment-manager
    role: "Deployment and operations"
```

**OPERATIONAL Domain Agents:**
```yaml
operational_agents:
  - id: process-mapper
    role: "Process mapping and documentation"

  - id: efficiency-optimizer
    role: "Optimization and improvement"

  - id: automation-builder
    role: "Automation implementation"

  - id: metrics-monitor
    role: "Monitoring and reporting"
```

---

## Step 3: Map Agents to Phases

Create mapping showing which agents operate in which phases:

```yaml
# .meta-sistema/agents/agent-phase-map.yaml
agent_phase_map:
  P0:
    primary: domain-analyst
    supporting: [source-researcher]
    handoff_to: P1

  P1:
    primary: pattern-synthesizer
    supporting: [domain-analyst]
    handoff_to: P2

  P2:
    primary: model-builder
    supporting: [pattern-synthesizer]
    handoff_to: P3

  P3:
    primary: content-generator
    supporting: [model-builder]
    handoff_to: P4

  P4:
    primary: fidelity-validator
    supporting: [domain-analyst, content-generator]
    handoff_to: null

coverage_check:
  gaps: []          # Phases without agents
  overlaps: []      # Multiple primaries for same phase (flag for review)
  orphans: []       # Agents not assigned to any phase
```

### Coverage Validation Rules

```python
def validate_coverage(agents, phases):
    # Rule 1: Every phase must have a primary agent
    for phase in phases:
        assert phase.primary_agent is not None

    # Rule 2: No agent should be orphaned
    for agent in agents:
        assert agent in any(phase.agents for phase in phases)

    # Rule 3: No duplicate primary agents
    primaries = [p.primary for p in phases]
    assert len(primaries) == len(set(primaries))
```

---

## Step 4: Define Agent Handoffs

Specify how work transitions between agents:

```yaml
# .meta-sistema/agents/agent-handoffs.yaml
handoffs:
  - from: domain-analyst
    to: pattern-synthesizer
    trigger: "Phase 0 complete, G0 passed"
    data_passed:
      - parsed_brief.yaml
      - clarifications.yaml
    format: yaml

  - from: pattern-synthesizer
    to: model-builder
    trigger: "Patterns identified, synthesis complete"
    data_passed:
      - patterns.yaml
      - insights.md
    format: yaml

  - from: model-builder
    to: content-generator
    trigger: "Model built, G2 passed"
    data_passed:
      - model.yaml
      - framework.md
    format: yaml

  - from: content-generator
    to: fidelity-validator
    trigger: "Content generated"
    data_passed:
      - generated_content/
    format: directory

handoff_protocol:
  format: |
    ## HANDOFF: {from_agent} → {to_agent}

    ### Context
    {what_was_done}

    ### Outputs Passed
    - {file_1}
    - {file_2}

    ### Instructions for Next Agent
    {what_to_do_next}

    ### Open Questions
    {any_questions_to_address}
```

---

## HUMAN CHECKPOINT: Agent Review (G3)

Present agent design summary to user:

```markdown
## SYSTEM AGENTS

### Overview
- **Total Agents:** {N}
- **Domain:** {type}
- **Phases Covered:** All {M} phases

### Agent Summary

| Agent | Role | Primary In | Responsibilities |
|-------|------|------------|------------------|
| {id} | {role} | P{N} | {brief} |
| {id} | {role} | P{N} | {brief} |
...

### Phase Coverage

| Phase | Primary Agent | Supporting | Handoff |
|-------|---------------|------------|---------|
| P0 | {agent} | {agents} | → P1 |
| P1 | {agent} | {agents} | → P2 |
...

### Handoffs
- {from} → {to}: {trigger}
...

### Validation
- ✅ All phases have primary agent
- ✅ No orphan agents
- ✅ Clear handoff definitions
- ✅ No overlapping responsibilities
```

**Use AskUserQuestion tool:**

```yaml
questions:
  - question: "Are these agents appropriate for your system?"
    header: "Agents"
    multiSelect: false
    options:
      - label: "Yes"
        description: "Agents look good, proceed to workflow design"
      - label: "Modify"
        description: "Adjust agent roles or add/remove agents"
      - label: "Rethink"
        description: "Agent design needs significant changes"
```

---

## Success Criteria Checklist

- [ ] Agent count matches component inventory
- [ ] All agents have complete personas
- [ ] Each phase has primary agent
- [ ] No gaps in phase coverage
- [ ] No overlapping responsibilities
- [ ] Handoffs clearly defined
- [ ] User reviewed agents (G3)

---

## Error Handling

### Too Few Agents
**Symptom:** Phases without agent coverage
**Cause:** Agent count underestimated
**Resolution:** Add agents for uncovered phases

### Overlapping Responsibilities
**Symptom:** Multiple agents claiming same work
**Cause:** Unclear boundaries
**Resolution:** Clarify boundaries, reassign responsibilities

### Orphan Agents
**Symptom:** Agents not assigned to any phase
**Cause:** Over-specification
**Resolution:** Remove orphan or assign to phase

### Missing Handoffs
**Symptom:** No defined handoff between consecutive phases
**Cause:** Incomplete handoff specification
**Resolution:** Define handoff for each phase transition

---

## Notes

- **P7 (Completeness):** Each agent must have full specification
- **P8 (Unique IDs):** Agent IDs must be unique, follow pattern
- **P11 (Boundaries):** Clear boundaries prevent overlap
- **Handoff Protocol:** Consistent format for all handoffs

---

## Related Tasks

- `design-structure` - Prerequisite: provides phases
- `design-workflows` - Uses agents for workflow design
- `define-tasks` - Uses agents for task assignment
- `generate-agents` - Uses specs to generate agent files
