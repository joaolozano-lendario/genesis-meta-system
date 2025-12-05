# {{SYSTEM_NAME}} - {{SYSTEM_TAGLINE}}

> **IMPORTANTE:** Antes de qualquer acao, LEIA `STATE.yaml` para entender o estado atual.

---

## PRIMEIRA ACAO EM QUALQUER SESSAO

```
1. LER: expansion-packs/{{SYSTEM_SLUG}}/STATE.yaml
2. VERIFICAR: current.phase e current.next_action
3. LER: O epic/task correspondente
4. CONTINUAR: Do item pendente
5. ATUALIZAR: STATE.yaml ao concluir trabalho
```

---

## Overview

{{SYSTEM_DESCRIPTION}}

**Domain Type:** {{DOMAIN_TYPE}}

{{#IF_TRANSFORMATION}}
**Core Transformation:**
- **De:** {{TRANSFORMATION_INPUT}}
- **Para:** {{TRANSFORMATION_OUTPUT}}
{{/IF_TRANSFORMATION}}

---

## Agent System

### Agent Activation
{{#EACH_AGENTS}}
- `@{{AGENT_ID}}` - {{AGENT_DESCRIPTION}}
{{/EACH_AGENTS}}

### Agent Commands
- Agent commands use the `*` prefix: `*help`, `*status`, `*exit`
- Slash commands use `/{{SLASH_PREFIX}}:tasks:task-name` pattern

### Agent Context
When an agent is active:
- Follow that agent's specific persona and expertise
- Use the agent's designated workflow patterns
- Maintain the agent's perspective throughout the interaction
- The agent.customization field ALWAYS takes precedence

---

## Working with User - Core Principles

### Git Workflow Rules

{{#IF_GIT_BRANCH}}
**Default Working Branch:** `{{GIT_BRANCH}}`
{{/IF_GIT_BRANCH}}

### Communication Protocol

**Executive Summary Pattern:**
- Start with 2-4 sentence summary
- Details available below if needed
- No fluff or unnecessary context

**Interaction Rules:**
- Map context BEFORE executing ("where is this defined?")
- Present 2-3 options with tradeoffs, let user decide
- English for code/comments, PT-BR for discussion when appropriate
- No emojis unless user uses them first
- Adapt immediately when user pivots (don't continue old task)

### Workflow Execution

**Before Implementation:**
1. Show structure/flow first
2. Ask: "Where should this live?"
3. Present: "Which approach fits your workflow?"
4. Validate: "Does this match your actual scenario?"

**During Development:**
- Strategic checkpoints: "Where are we? What's next?"
- Incremental validation: Prove with 1 example before scaling
- Show working demo before continuing
- Fail fast: Hours/days iteration, not weeks/months

---

## Technical Philosophy

```yaml
architecture:
  data_location: database  # not files for structured data
  configuration: YAML/JSON  # not hardcoded
  integration: connected    # no isolated systems
  validation: real_data    # not lorem ipsum
  documentation: after_proof  # not before

principles:
  language: English  # all code, variables, functions, comments
  reusability: DRY  # extract once, use N times
  scope: clear_boundaries  # lite vs pro features
  flexibility: config_over_code  # change without recompiling
```

---

## Anti-Patterns to Avoid

```python
REJECT = [
    "ceremony_blocking_mvp",
    "vanity_metrics",
    "isolated_systems",
    "fake_test_data",
    "rigid_automations",
    "implementing_without_context",
    "verbose_without_summary",
    "hardcoded_values",
    "theoretical_validation",
    "ignoring_pivot",
    "skip_checkpoint",        # NEVER skip elicitation points
    "assume_classification",  # ALWAYS confirm before acting
    "broken_references"       # NEVER reference non-existent files
]
```

---

## Framework Structure

```
expansion-packs/{{SYSTEM_SLUG}}/
├── STATE.yaml           # CONSCIENCIA - ler SEMPRE primeiro
├── CLAUDE.md            # Este arquivo
├── config.yaml          # Configuracao do sistema
│
├── agents/              # Agents especializados
{{#EACH_AGENT_FILES}}
│   ├── {{AGENT_FILE}}
{{/EACH_AGENT_FILES}}
│
├── tasks/               # Tasks executaveis
{{#EACH_TASK_FILES}}
│   ├── {{TASK_FILE}}
{{/EACH_TASK_FILES}}
│
├── workflows/           # Orquestracao de fases
{{#EACH_WORKFLOW_FILES}}
│   ├── {{WORKFLOW_FILE}}
{{/EACH_WORKFLOW_FILES}}
│
├── checklists/          # Quality gates
{{#EACH_CHECKLIST_FILES}}
│   ├── {{CHECKLIST_FILE}}
{{/EACH_CHECKLIST_FILES}}
│
├── templates/           # Esqueletos reutilizaveis
{{#EACH_TEMPLATE_FILES}}
│   ├── {{TEMPLATE_FILE}}
{{/EACH_TEMPLATE_FILES}}
│
├── knowledge/           # Knowledge base
{{#EACH_KNOWLEDGE_FILES}}
│   ├── {{KNOWLEDGE_FILE}}
{{/EACH_KNOWLEDGE_FILES}}
│
├── hooks/               # Automacoes
│   └── ...
│
└── ops/                 # SOPs operacionais
    └── ...
```

---

## Development Methodology

### Story-Driven Development
1. **Work from stories** - All development starts with a story or task
2. **Update progress** - Mark checkboxes as tasks complete: [ ] → [x]
3. **Track changes** - Maintain the File List section in the story
4. **Follow criteria** - Implement exactly what the acceptance criteria specify

### Code Standards
- Write clean, self-documenting code
- Follow existing patterns in the codebase
- Include comprehensive error handling
- Use TypeScript/JavaScript best practices

### State Management
- **STATE.yaml** is the single source of truth for system state
- Update STATE.yaml after every significant action
- Read STATE.yaml at the start of every session
- Track progress using scores and milestones

---

## Elicitation Protocol (Non-Negotiable)

Tasks with `elicit: true` MUST pause for human input. Never skip elicitation.

**Pattern:**
```markdown
## PRE-EXECUTION
- Present context
- Explain impact

## QUESTIONS
1. [Specific question]
2. [Specific question]

## OPTIONS
1. OPTION A - [Description + consequence]
2. OPTION B - [Description + consequence]

## GATE
[Wait for decision before proceeding]
```

---

## Checkpoint Protocol

**Strategic Checkpoints (human_checkpoint: true):**
- GO/NO-GO decisions
- Architecture validation
- Quality gates

**Types:**
| Type | When | Action |
|------|------|--------|
| GO_NO-GO | Major decision | Full stop until decision |
| REVIEW | Quality check | Present, continue on approval |
| APPROVAL | Final validation | Requires explicit approval |

---

{{#IF_DOMAIN_SPECIFIC}}
## Domain-Specific Rules

{{DOMAIN_SPECIFIC_RULES}}

{{/IF_DOMAIN_SPECIFIC}}

---

## Validation of Quality

| Metric | Threshold | Description |
|--------|-----------|-------------|
| Completeness | >= 95% | All required files exist |
| Consistency | = 100% | No broken references |
| Principles | >= 90% | Follows core principles |

---

## Key Files Reference

### Always Read First
- `expansion-packs/{{SYSTEM_SLUG}}/STATE.yaml` - Current state
- `expansion-packs/{{SYSTEM_SLUG}}/CLAUDE.md` - This file

### Read When Implementing
{{#EACH_KEY_IMPLEMENTATION_FILES}}
- `{{KEY_FILE}}`
{{/EACH_KEY_IMPLEMENTATION_FILES}}

### Reference Documentation
{{#EACH_REFERENCE_FILES}}
- `{{REF_FILE}}`
{{/EACH_REFERENCE_FILES}}

---

## Quick Commands Reference

{{#IF_SLASH_COMMANDS}}
### Slash Commands
{{#EACH_SLASH_COMMANDS}}
- `/{{SLASH_PREFIX}}:tasks:{{COMMAND_NAME}}` - {{COMMAND_DESCRIPTION}}
{{/EACH_SLASH_COMMANDS}}
{{/IF_SLASH_COMMANDS}}

### Common Operations
- Check state: Read STATE.yaml
- Update progress: Edit STATE.yaml scores/milestones
- Execute task: Use slash command or invoke agent

---

*{{SYSTEM_NAME}} v{{SYSTEM_VERSION}}*
*Generated by GENESIS Meta-System*
*Ler STATE.yaml para estado atual*
