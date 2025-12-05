---
task-id: resume-generation
name: Resume Interrupted Generation
agent: meta-orchestrator
version: 1.0.0
purpose: Resume a previously interrupted system generation from last checkpoint

workflow-mode: interactive
elicit: true
elicitation-type: guided

prerequisites:
  - Previous generation was interrupted
  - STATE.yaml has generation checkpoint data
  - Partial outputs exist

inputs:
  - name: system_slug
    type: string
    required: false
    description: "System slug to resume (auto-detected from STATE.yaml if not provided)"
  - name: force_phase
    type: enum
    required: false
    options: ["P0", "P1", "P2", "P3", "P4", "P5", "P6", "P7", "P8"]
    description: "Force restart from specific phase (overrides checkpoint)"

outputs:
  - path: "outputs/systems/{slug}/"
    description: Completed system (continues from checkpoint)

validation:
  success-criteria:
    - "Checkpoint detected correctly"
    - "Resumed from correct phase"
    - "Completed remaining phases"
    - "Final validation passed"

user-confirmation-required: true
---

# Resume Interrupted Generation

## Purpose

Resume a previously interrupted system generation from the last successful checkpoint. This enables long-running generations to survive interruptions without starting over.

## When to Use

**Use this task when:**
- Generation was interrupted (timeout, error, manual stop)
- Want to continue from last checkpoint
- STATE.yaml shows incomplete generation

**Do NOT use:**
- For new generations (use generate-system)
- For re-running specific phases (use force_phase option)
- When no checkpoint data exists

---

## Resume Protocol

### Step 1: Detect Checkpoint

**Action:** Read STATE.yaml for checkpoint data

```yaml
# Expected STATE.yaml content:
current:
  generating_system: "my-system"
  generation_phase: "P4"
  generation_gate: "G3 PASSED"
  last_checkpoint: "2025-12-04T10:30:00"
```

### Step 2: Verify Partial Outputs

**Action:** Check what was already generated

```markdown
## Checkpoint Detection

**System:** {{system_slug}}
**Last Completed Phase:** P{{n}} ({{phase_name}})
**Last Gate Passed:** G{{n}}
**Checkpoint Time:** {{timestamp}}

**Verified Outputs:**
- [x] domain-brief-validated.yaml
- [x] classification.yaml
- [x] architecture.yaml
- [x] agents/*.md ({{count}} files)
- [ ] workflows/*.yaml (incomplete)
- [ ] tasks/*.md (not started)
...

**Resume Point:** Phase P{{n+1}} ({{next_phase_name}})

**Proceed with resume?**
1. **YES** - Continue from checkpoint
2. **RESTART** - Start over from P0
3. **CANCEL** - Exit without action

Type 1-3:
```

### Step 3: Resume Execution

**Action:** Continue from next phase after checkpoint

The meta-orchestrator will:
1. Load validated outputs from previous phases
2. Skip already-completed phases
3. Execute from resume point
4. Complete remaining phases and gates

---

## Force Phase Option

If `force_phase` is provided, ignore checkpoint and start from specified phase:

```markdown
## Force Phase Selected

**Warning:** You selected to force restart from P{{n}}.

This will:
- Skip phases P0 to P{{n-1}}
- Assume their outputs are valid
- Regenerate from P{{n}} onwards

**Risks:**
- Inconsistencies if earlier outputs changed
- May need to re-validate entire system

**Proceed?**
1. **YES** - Force from P{{n}}
2. **NO** - Use normal checkpoint

Type 1-2:
```

---

## Checkpoint Data Structure

### What Gets Saved

After each gate passes:

```yaml
# STATE.yaml updates:
current:
  generating_system: "{slug}"
  generation_phase: "P{n}"
  generation_gate: "G{n} PASSED"
  last_checkpoint: "{timestamp}"

# Also saved to outputs/systems/{slug}/generation-state.yaml:
generation_state:
  status: "IN_PROGRESS"
  current_phase: "P{n}"
  phases_completed:
    - phase: "P0"
      gate: "G0"
      timestamp: "{time}"
      outputs: ["domain-brief-validated.yaml"]
    - phase: "P1"
      gate: "G1"
      timestamp: "{time}"
      outputs: ["classification.yaml"]
    # ... etc
  phases_remaining: ["P{n+1}", "P{n+2}", ...]
  resume_instructions: |
    To resume: /GENESIS:tasks:resume-generation {slug}
```

---

## Recovery Scenarios

### Scenario 1: Clean Interruption
- Gate passed, then stopped
- All checkpoint data intact
- Resume works automatically

### Scenario 2: Mid-Phase Interruption
- Stopped during phase (before gate)
- Partial outputs may exist
- Recommend: Restart from phase start

### Scenario 3: Corrupted State
- STATE.yaml or outputs corrupted
- Cannot determine checkpoint
- Options: Manual inspection or full restart

### Scenario 4: Outputs Modified Externally
- Someone edited generated files
- Checkpoint valid but outputs changed
- Recommend: Re-validate before resuming

---

## User Interaction

### On Resume Start

Present current state and options using AskUserQuestion:

**Questions:**
1. Confirm system slug to resume
2. Confirm resume from detected checkpoint OR force specific phase
3. Proceed/cancel

### On Resume Complete

Present final status:

```markdown
## Generation Complete (Resumed)

**System:** {{slug}}
**Resumed From:** Phase P{{resume_phase}}
**Completed Through:** Phase P8 (VALIDATE)

**Phases Executed This Session:**
- P{{resume_phase}}: {{status}}
- P{{resume_phase+1}}: {{status}}
...
- P8: VALIDATE - {{final_status}}

**Final Score:** {{score}}%
**Status:** {{COMPLETE/NEEDS_ATTENTION}}

**Output Location:** outputs/systems/{{slug}}/
```

---

## Error Handling

| Issue | Recovery |
|-------|----------|
| No checkpoint found | Offer to start fresh with generate-system |
| Corrupted outputs | Offer to restart from earlier phase |
| Dependencies missing | Re-run prerequisite phases |
| Validation fails | Run troubleshooting SOP |

---

## Quick Reference

```bash
# Resume from auto-detected checkpoint
/GENESIS:tasks:resume-generation

# Resume specific system
/GENESIS:tasks:resume-generation my-system

# Force restart from specific phase
/GENESIS:tasks:resume-generation my-system --force-phase=P3
```

---

**GENESIS v0.3.0** | Resume Generation Task
**Principles:** P2 (State-Externalized), P8 (Fail-Fast-Recover)
