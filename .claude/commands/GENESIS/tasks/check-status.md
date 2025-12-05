---
task-id: check-status
name: Check GENESIS Status
agent: meta-orchestrator
version: 1.0.0
purpose: Display current status of GENESIS and any in-progress generations

workflow-mode: read-only
elicit: false

prerequisites:
  - STATE.yaml accessible

inputs: []

outputs:
  - type: display
    description: Status summary displayed to user

validation:
  success-criteria:
    - "STATE.yaml read successfully"
    - "Status displayed clearly"

user-confirmation-required: false
---

# Check GENESIS Status

## Purpose

Quick status check for GENESIS meta-system. Shows current development state, any in-progress generations, and relevant metrics.

## When to Use

**Use this task when:**
- Starting a new session
- Want to know current GENESIS state
- Checking on in-progress generation
- Reviewing milestones progress

**This task is read-only** - it doesn't modify anything.

---

## Execution Protocol

### Step 1: Read State Files

**Action:** Read essential state files in parallel:

```yaml
files_to_read:
  - D:/deploy-ready/genesis/STATE.yaml
  - D:/deploy-ready/genesis/ROADMAP.md (if exists)
  - outputs/systems/ (list directories)
```

### Step 2: Format Status Display

**Output Format:**

```markdown
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
 GENESIS STATUS
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Version:    {{version}}
Status:     {{status}}
Phase:      {{current_phase}}

━━━ SCORES ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Overall:      {{overall_score}}% (target: 89%)
Components:   {{components_score}}%
Principles:   {{principles_score}}%
Integration:  {{integration_score}}%

━━━ COMPONENTS ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Agents:         {{agents_implemented}}/{{agents_needed}} {{status_icon}}
Tasks:          {{tasks_implemented}}/{{tasks_needed}} {{status_icon}}
Templates:      {{templates_implemented}}/{{templates_needed}} {{status_icon}}
Knowledge:      {{knowledge_implemented}}/{{knowledge_needed}} {{status_icon}}
Slash Commands: {{commands_implemented}}/{{commands_needed}} {{status_icon}}
Skills:         {{skills_implemented}}/{{skills_needed}} {{status_icon}}
Hooks:          {{hooks_implemented}}/{{hooks_needed}} {{status_icon}}

━━━ MILESTONES ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

M0 Foundation Assessment:  {{status}}
M1 Core Foundation:        {{status}}
M2 Claude Code Integration:{{status}}
M3 Tasks Complete:         {{status}}
M4 Validation & Polish:    {{status}}

━━━ CURRENT WORK ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

Last Action:  {{last_action}}
Next Action:  {{next_action}}
Epic:         {{current_epic}}

━━━ ACTIVE GENERATIONS ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

{{if_generating}}
System:       {{generating_system}}
Phase:        {{generation_phase}}
Last Gate:    {{generation_gate}}
Checkpoint:   {{last_checkpoint}}
{{else}}
No active generations.
{{endif}}

━━━ GENERATED SYSTEMS ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

{{systems_list_or_none}}

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
```

---

## Status Icons

| Icon | Meaning |
|------|---------|
| `[DONE]` | Complete (100%) |
| `[PROG]` | In progress (> 0%) |
| `[----]` | Not started (0%) |
| `[WARN]` | Has issues |
| `[FAIL]` | Critical issues |

---

## Quick Actions Suggested

Based on status, suggest relevant next actions:

```markdown
━━━ SUGGESTED ACTIONS ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

{{if_generation_in_progress}}
> Resume generation: /GENESIS:tasks:resume-generation

{{elseif_ready_to_generate}}
> Start new generation: /GENESIS:tasks:generate-system

{{elseif_needs_development}}
> Continue development: See BACKLOG/{{current_epic}}.md

{{endif}}
```

---

## Critical Gaps Highlighted

If critical gaps exist, highlight them:

```markdown
━━━ CRITICAL GAPS ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

{{for each critical gap}}
- GAP-{{id}}: {{name}} - {{status}}
{{endfor}}
```

---

## Error Handling

| Issue | Response |
|-------|----------|
| STATE.yaml not found | Display minimal status + setup instructions |
| Corrupted STATE.yaml | Attempt recovery, show warning |
| No outputs directory | Create it, note in status |

---

## Quick Reference

```bash
# Check current status
/GENESIS:tasks:check-status

# Also available as shorthand
/GENESIS:status
```

---

**GENESIS v0.3.0** | Status Check Task
**Principles:** P2 (State-Externalized), P9 (Context-Minimal)
