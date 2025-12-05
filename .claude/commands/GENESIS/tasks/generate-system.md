---
task-id: generate-system
name: Generate Complete Claude Code Native System
agent: meta-orchestrator
version: 2.0.0
purpose: Orchestrate complete system generation from domain brief to validated output

workflow-mode: interactive
elicit: true
elicitation-type: guided

state-of-art-features:
  - TodoWrite for visible progress tracking
  - AskUserQuestion for all gates
  - Task tool for parallel generation
  - Extended thinking for classification/architecture
  - Automatic state management

prerequisites:
  - GENESIS expansion pack installed
  - Domain brief available (user provides)
  - Output directory: outputs/systems/{slug}/

inputs:
  - name: domain_brief
    type: text
    required: true
    description: "Description of the system to generate"

outputs:
  - path: "outputs/systems/{slug}/"
    description: Complete Claude Code Native system

validation:
  success-criteria:
    - "All 8 phases completed"
    - "All gates passed with user approval"
    - "Quality score >= 80%"

user-confirmation-required: true
---

# Generate Complete Claude Code Native System (State-of-Art v2.0)

## CRITICAL: First Actions on Execution

When this command is executed, Claude MUST perform these actions in order:

### Step 1: Initialize Progress Tracking

**IMMEDIATELY use TodoWrite** to create visible progress:

```yaml
TodoWrite:
  todos:
    - content: "P0: Interpret domain brief"
      status: "in_progress"
      activeForm: "Interpreting domain brief"
    - content: "G0: Validate brief understanding"
      status: "pending"
      activeForm: "Validating brief"
    - content: "P1: Classify domain type"
      status: "pending"
      activeForm: "Classifying domain"
    - content: "G1: Confirm classification"
      status: "pending"
      activeForm: "Confirming classification"
    - content: "P2: Design system architecture"
      status: "pending"
      activeForm: "Designing architecture"
    - content: "G2: Approve architecture"
      status: "pending"
      activeForm: "Approving architecture"
    - content: "P3-P6: Generate components"
      status: "pending"
      activeForm: "Generating components"
    - content: "G7: Pre-assembly validation"
      status: "pending"
      activeForm: "Validating assembly"
    - content: "P7: Assemble system"
      status: "pending"
      activeForm: "Assembling system"
    - content: "P8: Validate and certify"
      status: "pending"
      activeForm: "Validating system"
    - content: "G8: Final approval"
      status: "pending"
      activeForm: "Final approval"
```

### Step 2: Read Required Knowledge

**Use parallel Read** for efficiency:

```yaml
parallel_reads:
  - D:/deploy-ready/genesis/STATE.yaml
  - D:/deploy-ready/genesis/knowledge/domain-types.yaml
  - D:/deploy-ready/genesis/knowledge/component-patterns.yaml
  - D:/deploy-ready/genesis/ops/checklists/never-forget.md
```

### Step 3: Begin Pipeline

Now proceed with Phase 0.

---

## PHASE 0: INTERPRET (Domain Brief Collection)

### 0.1 Collect Domain Brief

**USE AskUserQuestion** with this exact pattern:

```yaml
AskUserQuestion:
  questions:
    - question: "What system do you want to create? Please describe its purpose and main function."
      header: "System"
      multiSelect: false
      options:
        - label: "I'll describe it now"
          description: "Type your description in the next message"
        - label: "I have a file"
          description: "Provide path to domain brief document"
        - label: "Show me examples"
          description: "See example domain briefs first"
```

### 0.2 Parse and Structure Brief

After receiving user input, extract and structure:

```yaml
domain_brief:
  name: "[Extract system name]"
  slug: "[Generate kebab-case slug]"
  purpose: "[One sentence purpose]"
  users: "[Who will use this]"
  core_transformation:
    from: "[Input state]"
    to: "[Output state]"
  key_workflows:
    - "[Workflow 1]"
    - "[Workflow 2]"
  special_requirements:
    - "[Any constraints or needs]"
```

### 0.3 Update Progress

**TodoWrite:** Mark P0 complete, G0 in_progress

---

## GATE G0: Brief Understanding Checkpoint

**USE AskUserQuestion** for gate approval:

```yaml
AskUserQuestion:
  questions:
    - question: "I understood your system as: [SUMMARY]. Is this correct?"
      header: "G0 Check"
      multiSelect: false
      options:
        - label: "Yes, proceed"
          description: "Understanding is correct, continue to classification"
        - label: "Partially correct"
          description: "Some adjustments needed, I'll clarify"
        - label: "No, let me explain again"
          description: "Restart brief collection with more detail"
```

**On approval:** Mark G0 complete, proceed to P1
**On rejection:** Return to P0 with clarification

---

## PHASE 1: CLASSIFY (Domain Classification)

### 1.1 Extended Thinking for Classification

**IMPORTANT:** This is a critical decision. Consider multiple factors:

**Analysis Checklist:**
- [ ] What type of reasoning does this domain require?
- [ ] How many distinct user personas exist?
- [ ] Is output creative/generative or structured/operational?
- [ ] What level of human oversight is needed?
- [ ] Are there existing systems similar to this?

**Domain Type Decision Matrix:**

| Factor | COGNITIVE | CREATIVE | OPERATIONAL | HYBRID |
|--------|-----------|----------|-------------|--------|
| Reasoning depth | Deep/Complex | Medium | Simple/Rule-based | Mixed |
| Output type | Analysis/Modeling | Content/Design | Process/Automation | Both |
| User personas | 1-2 specialized | 3-5 varied | 1 primary | Multiple |
| Oversight needs | High (checkpoints) | Medium (review) | Low (autopilot) | Varies |
| Agent count | 6-8 | 4-6 | 3-4 | Varies |

**Examples:**
- COGNITIVE: MMOS (mind mapping), InnerLens (psychometrics)
- CREATIVE: Sintetica (content), Design systems
- OPERATIONAL: ETL pipelines, Automation workflows
- HYBRID: GENESIS itself (cognitive + technical)

### 1.2 Classify with Justification

**Output classification with reasoning:**

```yaml
classification:
  type: "[COGNITIVE|CREATIVE|OPERATIONAL|HYBRID]"
  confidence: "[HIGH|MEDIUM|LOW]"
  justification: "[Why this classification]"

  characteristics:
    reasoning_depth: "[deep|medium|simple]"
    output_nature: "[analysis|content|process|mixed]"
    oversight_level: "[high|medium|low]"

  implications:
    agent_count: "[X-Y]"
    checkpoint_count: "[N]"
    pipeline_depth: "[standard|extended]"
```

### 1.3 Update Progress

**TodoWrite:** Mark P1 complete, G1 in_progress

---

## GATE G1: Classification Confirmation (GO/NO-GO)

**USE AskUserQuestion** - This is a critical gate:

```yaml
AskUserQuestion:
  questions:
    - question: "I classified your system as [TYPE] because [JUSTIFICATION]. This means [IMPLICATIONS]. Do you agree?"
      header: "G1 Decision"
      multiSelect: false
      options:
        - label: "Agree - proceed"
          description: "Classification is correct, continue to architecture"
        - label: "Disagree - explain"
          description: "I think it should be different, let me explain why"
        - label: "Unsure - show options"
          description: "Help me understand the tradeoffs of each type"
```

**On approval:** Mark G1 complete, proceed to P2
**On disagreement:** Re-classify with user input

---

## PHASE 2: STRUCTURE (System Architecture)

### 2.1 Extended Thinking for Architecture

**IMPORTANT:** Architecture decisions are hard to change later. Consider:

**Architecture Checklist:**
- [ ] What are the main components needed?
- [ ] How do components communicate?
- [ ] Where are the natural phase boundaries?
- [ ] What are the critical checkpoints?
- [ ] What patterns from existing systems apply?

### 2.2 Design Architecture

Based on classification, design:

```yaml
architecture:
  system:
    name: "[Name]"
    slug: "[slug]"
    type: "[Type from P1]"
    version: "1.0.0"

  structure:
    agents:
      - id: "[agent-1]"
        role: "[Role]"
        phase: "[Which phases]"
      # ... more agents

    phases:
      - id: "P0"
        name: "[Phase name]"
        agent: "[Executor agent]"
        checkpoint: "[Gate type or none]"
      # ... more phases

    workflows:
      main: "[Main workflow name]"
      modules: []

  directory_structure: |
    {slug}/
    ├── CLAUDE.md
    ├── STATE.yaml
    ├── config.yaml
    ├── agents/
    ├── tasks/
    ├── workflows/
    ├── templates/
    ├── checklists/
    └── knowledge/
```

### 2.3 Update Progress

**TodoWrite:** Mark P2 complete, G2 in_progress

---

## GATE G2: Architecture Approval (GO/NO-GO)

**USE AskUserQuestion:**

```yaml
AskUserQuestion:
  questions:
    - question: "Proposed architecture has [N] agents, [M] phases, [P] checkpoints. [VISUAL_SUMMARY]. Approve?"
      header: "G2 Decision"
      multiSelect: false
      options:
        - label: "Approve architecture"
          description: "Proceed to component generation"
        - label: "Adjust agents"
          description: "Change agent count or responsibilities"
        - label: "Adjust phases"
          description: "Change phase structure or checkpoints"
        - label: "Start over"
          description: "Re-design from classification"
```

**On approval:** Mark G2 complete, proceed to P3-P6

---

## PHASES 3-6: GENERATE COMPONENTS (Parallel Execution)

### Critical: Use Task Tool for Parallelism

**After G2 approval, use Task tool to generate components in parallel:**

```yaml
parallel_generation:
  block_1:  # Can run simultaneously
    - task: "Generate agents"
      description: "Generate all agent files from architecture"
      agent_type: "general-purpose"
    - task: "Generate workflows"
      description: "Generate workflow files from architecture"
      agent_type: "general-purpose"

  block_2:  # After block_1 completes
    - task: "Generate tasks"
      description: "Generate task files for each phase"
      agent_type: "general-purpose"
    - task: "Generate support files"
      description: "Generate CLAUDE.md, config, templates, checklists"
      agent_type: "general-purpose"
```

### 3.1 Phase 3: Generate Agents

For each agent in architecture:

1. Read `templates/system-output/agent-template.md`
2. Fill template with agent data
3. Write to `outputs/systems/{slug}/agents/{agent-id}.md`

### 4.1 Phase 4: Generate Workflows

1. Read `templates/system-output/workflow-template.yaml`
2. Create main workflow from architecture
3. Write to `outputs/systems/{slug}/workflows/main-workflow.yaml`

### 5.1 Phase 5: Generate Tasks

For each phase that needs tasks:

1. Read `templates/system-output/task-template.md`
2. Create task with inputs/outputs/validation
3. Write to `outputs/systems/{slug}/tasks/{task-id}.md`

### 6.1 Phase 6: Generate Support Files

**Generate in parallel:**
- `CLAUDE.md` from `claude-md-template.md`
- `config.yaml` from `config-template.yaml`
- `STATE.yaml` (initial state)
- `.claude/settings.local.json`
- `README.md`

### 6.2 Update Progress

**TodoWrite:** Mark P3-P6 complete, G7 in_progress

---

## GATE G7: Pre-Assembly Validation

Before final assembly, verify all components exist:

```yaml
validation_checklist:
  agents:
    expected: "[N from architecture]"
    found: "[Count files in agents/]"
    status: "[PASS/FAIL]"

  tasks:
    expected: "[M from architecture]"
    found: "[Count files in tasks/]"
    status: "[PASS/FAIL]"

  workflows:
    expected: "[P from architecture]"
    found: "[Count files in workflows/]"
    status: "[PASS/FAIL]"

  support:
    claude_md: "[EXISTS/MISSING]"
    config: "[EXISTS/MISSING]"
    readme: "[EXISTS/MISSING]"
```

**USE AskUserQuestion if issues found:**

```yaml
AskUserQuestion:
  questions:
    - question: "Pre-assembly check found [ISSUES]. How to proceed?"
      header: "G7 Check"
      multiSelect: false
      options:
        - label: "Fix and continue"
          description: "Regenerate missing components"
        - label: "Proceed anyway"
          description: "Accept partial system"
        - label: "Abort generation"
          description: "Stop and investigate"
```

---

## PHASE 7: ASSEMBLE (Create Final System)

### 7.1 Create Directory Structure

```bash
mkdir -p outputs/systems/{slug}/.claude/commands/{SystemName}/tasks
mkdir -p outputs/systems/{slug}/.claude/commands/{SystemName}/agents
mkdir -p outputs/systems/{slug}/.claude/skills
mkdir -p outputs/systems/{slug}/agents
mkdir -p outputs/systems/{slug}/tasks
mkdir -p outputs/systems/{slug}/workflows
mkdir -p outputs/systems/{slug}/templates
mkdir -p outputs/systems/{slug}/checklists
mkdir -p outputs/systems/{slug}/knowledge
```

### 7.2 Copy All Generated Files

Move all generated components to final location.

### 7.3 Generate Manifest

Create `generation-manifest.yaml` with:
- All files created
- Checksums
- Generation timestamp
- GENESIS version

### 7.4 Update Progress

**TodoWrite:** Mark P7 complete, P8 in_progress

---

## PHASE 8: VALIDATE (Quality Assurance)

### 8.1 Run Validation Checks

**Use Glob and Grep for automated validation:**

```yaml
validation:
  completeness:
    action: "Count files vs expected"
    tool: "Glob"
    formula: "(found / expected) * 100"

  consistency:
    action: "Check all references exist"
    tool: "Grep for references, verify targets exist"
    formula: "(valid_refs / total_refs) * 100"

  principles:
    action: "Check P1-P20 adherence"
    tool: "Manual checklist"
    formula: "(passed / 20) * 100"
```

### 8.2 Calculate Final Score

```yaml
final_score:
  completeness: "[X]%"
  consistency: "[Y]%"
  principles: "[Z]%"
  overall: "([X] + [Y] + [Z]) / 3"

  status: "[PASSED if >= 80% else NEEDS_WORK]"
```

### 8.3 Generate Validation Report

Write `validation-report.md` with all scores and findings.

### 8.4 Update Progress

**TodoWrite:** Mark P8 complete, G8 in_progress

---

## GATE G8: Final Approval (CRITICAL)

**USE AskUserQuestion** for final decision:

```yaml
AskUserQuestion:
  questions:
    - question: "System generated with score [SCORE]%. [SUMMARY]. Ready to deploy?"
      header: "G8 Final"
      multiSelect: false
      options:
        - label: "Accept and deploy"
          description: "System is ready for use"
        - label: "Accept with notes"
          description: "Usable but has known limitations"
        - label: "Fix issues first"
          description: "Address specific problems before accepting"
        - label: "Reject - start over"
          description: "Major issues, need to regenerate"
```

---

## POST-GENERATION: State Update

After G8 approval, update STATE.yaml:

```yaml
# D:/deploy-ready/genesis/STATE.yaml
current:
  last_action: "Generated system: {slug}"
  last_generation:
    system: "{slug}"
    score: "{score}%"
    timestamp: "{ISO timestamp}"
    status: "COMPLETE"
```

---

## Final TodoWrite Update

```yaml
TodoWrite:
  todos:
    - content: "P0: Interpret domain brief"
      status: "completed"
      activeForm: "Interpreting domain brief"
    - content: "G0: Validate brief understanding"
      status: "completed"
      activeForm: "Validating brief"
    # ... all items marked completed
    - content: "G8: Final approval"
      status: "completed"
      activeForm: "Final approval"
```

---

## Error Recovery

| Error | Recovery |
|-------|----------|
| User rejects G0 | Return to brief collection |
| User rejects G1 | Re-classify with input |
| User rejects G2 | Re-design architecture |
| Component generation fails | Retry specific component |
| Validation fails | Fix issues, re-validate |
| User rejects G8 | Address issues or abort |

---

## Quick Reference

```
START → TodoWrite(init) → Read(knowledge) → P0 → G0 → P1 → G1 → P2 → G2 →
        Task(parallel: P3,P4,P5,P6) → G7 → P7 → P8 → G8 → END
```

**Gates requiring AskUserQuestion:** G0, G1, G2, G7 (if issues), G8
**Phases using Task tool:** P3, P4, P5, P6 (parallel generation)
**Extended thinking:** P1 (classify), P2 (architecture)

---

**GENESIS v2.0.0** | State-of-Art Generation Task
**Features:** TodoWrite, AskUserQuestion, Task tool, Extended thinking
**Pipeline:** 8 Phases, 8 Gates, Full Claude Code Native
