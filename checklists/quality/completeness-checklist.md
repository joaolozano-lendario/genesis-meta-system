# Completeness Checklist

**Version:** 1.0
**Purpose:** Validate that all required components exist in generated system
**Owner:** system-validator
**When to use:** Phase 8 - Validation
**Blocking:** YES

[[LLM: INITIALIZATION INSTRUCTIONS
REQUIRED ARTIFACTS: Complete generated system in outputs/systems/{slug}/
VALIDATION APPROACH: File existence and content validation
EXECUTION MODE: YOLO (automated)
]]

## SECTION 1: Core Files

- [ ] `CLAUDE.md` exists
- [ ] `CLAUDE.md` has Overview section
- [ ] `CLAUDE.md` has Agents section
- [ ] `CLAUDE.md` has Commands Reference section
- [ ] `CLAUDE.md` has Quick Start section
- [ ] `config.yaml` exists
- [ ] `config.yaml` is valid YAML syntax
- [ ] `.claude/settings.local.json` exists

## SECTION 2: Agents

- [ ] `agents/` directory exists
- [ ] At least 1 agent file exists
- [ ] Orchestrator agent exists [[LLM: Look for agent with "orchestrator" in name or id]]
- [ ] Each agent has `name` field
- [ ] Each agent has `id` field
- [ ] Each agent has `persona` section
- [ ] Each agent has `commands` list
- [ ] Each agent has `core_principles` (3+)
- [ ] Each agent has `activation-instructions` (5+)

## SECTION 3: Tasks

- [ ] `tasks/` directory exists
- [ ] At least 1 task file exists
- [ ] Each task has `task-id` field
- [ ] Each task has `name` field
- [ ] Each task has `purpose` field
- [ ] Each task has `agent` field
- [ ] Each task has `inputs` section
- [ ] Each task has `outputs` section
- [ ] Each task has `Instructions` section
- [ ] Critical tasks have `elicit: true`

## SECTION 4: Workflows

- [ ] `workflows/` directory exists
- [ ] Main workflow file exists
- [ ] Main workflow has `sequence` defined
- [ ] All phases in sequence have `agent` assigned
- [ ] Gates defined between phases

## SECTION 5: Support (Optional but Recommended)

- [ ] `templates/` directory exists (if templates needed)
- [ ] `checklists/` directory exists (if gates defined)
- [ ] `knowledge/` directory exists (if domain KB specified)

## SCORING

```
Required items: 25 (Sections 1-4)
Optional items: 3 (Section 5)

Completeness Score = (items_present / required_items) * 100

Threshold: >= 95%
```

## Final Sign-Off

- Validated by: _____
- Date: _____
- Score: ____%
- Status: [ ] PASS [ ] CONDITIONAL [ ] FAIL
