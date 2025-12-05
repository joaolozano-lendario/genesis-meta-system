---
task-id: delete-system
name: Delete Generated System
agent: meta-orchestrator
version: 2.0.0
purpose: Safely delete a generated system with confirmation

workflow-mode: interactive
elicit: true
elicitation-type: guided
user-confirmation-required: true

inputs:
  - name: system_path
    type: string
    required: true
    description: "Path to the system to delete"

outputs:
  - description: Confirmation of deletion
---

# Delete Generated System

## Purpose

Safely delete a GENESIS-generated system with multiple confirmation steps to prevent accidental data loss.

## CRITICAL: This action is IRREVERSIBLE

Deleted systems cannot be recovered unless backed up externally.

## Execution

**Step 1: Validate system exists**

```yaml
Glob:
  pattern: "CLAUDE.md"
  path: "{system_path}"
```

If not found:

```markdown
## System Not Found

No system found at `{system_path}`.

Use `/GENESIS:tasks:list-systems` to see available systems.
```

**Step 2: Read system info**

Read `{system_path}/config.yaml` to get system name and details.

**Step 3: Show what will be deleted**

```yaml
Glob:
  pattern: "**/*"
  path: "{system_path}"
```

Count all files that will be deleted.

**Step 4: First confirmation**

```yaml
AskUserQuestion:
  questions:
    - question: "Delete system '{system_name}' at {system_path}? This will remove {N} files."
      header: "Confirm"
      multiSelect: false
      options:
        - label: "Yes, delete"
          description: "I understand this is permanent"
        - label: "Show files first"
          description: "List all files that will be deleted"
        - label: "Cancel"
          description: "Don't delete anything"
```

**Step 5: If "Show files first" selected**

List all files:

```markdown
## Files to be Deleted

### Structure
```
{system_path}/
├── CLAUDE.md
├── STATE.yaml
├── config.yaml
├── README.md
├── agents/
│   ├── agent-1.md
│   ├── agent-2.md
...
```

### Summary
- **Agents:** {N} files
- **Tasks:** {N} files
- **Workflows:** {N} files
- **Templates:** {N} files
- **Knowledge:** {N} files
- **Other:** {N} files
- **TOTAL:** {N} files

---

**Do you want to proceed with deletion?**
```

Then ask again for confirmation.

**Step 6: Final confirmation (TYPE TO CONFIRM)**

```yaml
AskUserQuestion:
  questions:
    - question: "FINAL CONFIRMATION: Type the system name '{system_name}' to confirm deletion"
      header: "FINAL"
      multiSelect: false
      options:
        - label: "DELETE"
          description: "I confirm I want to delete this system"
        - label: "CANCEL"
          description: "I changed my mind, don't delete"
```

**Step 7: Execute deletion**

Only if both confirmations passed:

```bash
rm -rf "{system_path}"
```

**Step 8: Verify deletion**

```yaml
Glob:
  pattern: "CLAUDE.md"
  path: "{system_path}"
```

Should return empty (system deleted).

**Step 9: Report results**

```markdown
## System Deleted

**System:** {system_name}
**Location:** `{system_path}`
**Files removed:** {N}
**Timestamp:** {ISO timestamp}

### What was deleted
- {N} agents
- {N} tasks
- {N} workflows
- {N} templates
- {N} knowledge files
- Configuration files

### Note

This action cannot be undone. If you need to recreate this system,
use `/GENESIS:tasks:generate-system` with the original domain brief.

---

*Deletion completed by GENESIS v2.0.0*
```

---

## Safety Features

1. **System verification** - Confirms system exists before deletion
2. **File count display** - Shows exactly what will be deleted
3. **Two-step confirmation** - Requires explicit consent twice
4. **Verification** - Confirms deletion completed

---

**GENESIS v2.0.0** | Delete System Utility
**WARNING:** Irreversible operation - use with caution
