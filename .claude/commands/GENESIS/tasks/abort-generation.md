---
task-id: abort-generation
name: Abort Active Generation
agent: meta-orchestrator
version: 1.0.0
purpose: Safely abort an in-progress system generation and clean up state

workflow-mode: interactive
elicit: true
elicitation-type: confirmation

prerequisites:
  - Active generation exists
  - STATE.yaml has generation data

inputs:
  - name: system_slug
    type: string
    required: false
    description: "System slug to abort (auto-detected if only one active)"
  - name: cleanup_level
    type: enum
    required: false
    options: ["preserve", "partial", "full"]
    default: "preserve"
    description: "How much to clean up after abort"

outputs:
  - path: "expansion-packs/meta-sistema/STATE.yaml"
    description: Updated state (generation cleared)
  - path: "outputs/systems/{slug}/.aborted"
    description: Abort marker file with details

validation:
  success-criteria:
    - "Generation state cleared"
    - "Cleanup performed per selection"
    - "Abort logged"

user-confirmation-required: true
---

# Abort Active Generation

## Purpose

Safely abort an in-progress system generation. This task properly cleans up state, preserves work if desired, and logs the abort for future reference.

## When to Use

**Use this task when:**
- Need to stop an in-progress generation
- Want to start over with different parameters
- Generation is stuck or taking too long
- Requirements changed mid-generation

**Do NOT use:**
- For completed generations (use delete or archive)
- When no generation is active (nothing to abort)

---

## Cleanup Levels

### Preserve (Default)
- Clear generation state in STATE.yaml
- Keep ALL generated files
- Mark outputs as "aborted but preserved"
- Can resume later with resume-generation

### Partial
- Clear generation state
- Keep completed phase outputs only
- Remove incomplete phase outputs
- Partial resume possible

### Full
- Clear generation state
- Delete ALL generated outputs
- Remove system directory
- Start completely fresh next time

---

## Abort Protocol

### Step 1: Detect Active Generation

**Action:** Read STATE.yaml for active generation

```yaml
# Looking for:
current:
  generating_system: "my-system"
  generation_phase: "P4"
  generation_gate: "G3 PASSED"
```

If no active generation found:

```markdown
## No Active Generation

There is no generation currently in progress.

**Available Actions:**
- Start new generation: /GENESIS:tasks:generate-system
- Check status: /GENESIS:tasks:check-status

Exiting.
```

### Step 2: Confirm Abort

**Action:** Use AskUserQuestion for confirmation

```markdown
## Abort Generation Confirmation

**System Being Generated:** {{system_slug}}
**Current Phase:** P{{n}} ({{phase_name}})
**Last Gate Passed:** G{{n}}
**Time Elapsed:** {{duration}}

**Work Completed:**
- [x] Phase 0-{{n-1}} (complete)
- [ ] Phase {{n}} (in progress)
- [ ] Phase {{n+1}}-8 (not started)

**Cleanup Options:**

1. **PRESERVE** (Recommended)
   - Keep all generated files
   - Can resume later with resume-generation
   - No data loss

2. **PARTIAL**
   - Keep completed phases only
   - Remove incomplete work
   - Partial resume possible

3. **FULL**
   - Delete everything generated
   - Start fresh next time
   - Cannot recover

4. **CANCEL**
   - Don't abort
   - Continue generation

Select 1-4:
```

### Step 3: Execute Abort

Based on selection:

**PRESERVE:**
```yaml
actions:
  - Create .aborted marker file
  - Update STATE.yaml to clear generation
  - Log abort in session log
  - Keep all files intact
```

**PARTIAL:**
```yaml
actions:
  - Create .aborted marker file
  - Delete incomplete phase outputs
  - Update STATE.yaml to clear generation
  - Log abort with cleanup details
```

**FULL:**
```yaml
actions:
  - Delete entire outputs/systems/{slug}/ directory
  - Update STATE.yaml to clear generation
  - Log abort with full cleanup
```

### Step 4: Generate Abort Report

**Output:** `.aborted` marker file (if not full cleanup)

```yaml
# outputs/systems/{slug}/.aborted
abort_info:
  aborted_at: "{{timestamp}}"
  aborted_by: "user"
  phase_at_abort: "P{{n}}"
  gate_at_abort: "G{{n}}"
  cleanup_level: "{{level}}"
  preserved_outputs:
    - domain-brief-validated.yaml
    - classification.yaml
    - architecture.yaml
    - agents/
    # ... etc based on what was completed
  deleted_outputs:
    - workflows/  # if partial/full
    # ... etc
  resume_possible: true/false
  resume_command: "/GENESIS:tasks:resume-generation {{slug}}"
```

### Step 5: Update STATE.yaml

Clear generation state:

```yaml
# Before:
current:
  generating_system: "my-system"
  generation_phase: "P4"
  generation_gate: "G3 PASSED"
  last_checkpoint: "2025-12-04T10:30:00"

# After:
current:
  phase: "IMPLEMENTATION"
  last_action: "Generation aborted: my-system (P4)"
  next_action: "Ready for new generation or resume"
  # generation fields removed
```

### Step 6: Confirm Abort Complete

```markdown
## Abort Complete

**System:** {{slug}}
**Cleanup Level:** {{level}}
**Status:** Aborted successfully

{{if_preserve}}
**Preserved Files:** {{file_count}} files kept
**Resume Command:** /GENESIS:tasks:resume-generation {{slug}}
{{endif}}

{{if_full}}
**All files deleted.** Start fresh with:
/GENESIS:tasks:generate-system
{{endif}}

**State cleared.** GENESIS ready for new work.
```

---

## Error Handling

| Issue | Response |
|-------|----------|
| STATE.yaml locked | Retry with timeout, then force |
| Outputs locked | Warn user, try again |
| Cannot delete | Log warning, continue with state cleanup |
| Corrupted state | Force clear state, log issue |

---

## Undo Abort

If PRESERVE was selected:
- Files still exist
- Can resume with resume-generation
- Or manually continue work

If PARTIAL/FULL was selected:
- Cannot undo deletion
- Must regenerate deleted phases

---

## Quick Reference

```bash
# Abort with preserve (default)
/GENESIS:tasks:abort-generation

# Abort specific system
/GENESIS:tasks:abort-generation my-system

# Abort with full cleanup
/GENESIS:tasks:abort-generation my-system --cleanup=full
```

---

**GENESIS v0.3.0** | Abort Generation Task
**Principles:** P2 (State-Externalized), P8 (Fail-Fast-Recover)
