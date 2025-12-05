---
task-id: export-system
name: Export Generated System
agent: meta-orchestrator
version: 2.0.0
purpose: Export a generated system to an external directory for deployment

workflow-mode: interactive
elicit: true
elicitation-type: guided
user-confirmation-required: true

inputs:
  - name: system_path
    type: string
    required: true
    description: "Path to the system to export (e.g., outputs/systems/growth-os/)"
  - name: export_path
    type: string
    required: true
    description: "Destination path for export"
  - name: export_mode
    type: enum
    required: false
    options: ["full", "minimal", "claude-only"]
    default: "full"

outputs:
  - path: "{export_path}/"
    description: Exported system files
---

# Export Generated System

## Purpose

Export a GENESIS-generated system to an external directory, making it ready for standalone use or deployment to another project.

## Execution

**Step 1: Validate inputs**

Use AskUserQuestion if system_path not provided:

```yaml
AskUserQuestion:
  questions:
    - question: "Which system do you want to export?"
      header: "System"
      multiSelect: false
      options:
        - label: "Let me specify path"
          description: "I'll provide the system path"
        - label: "List available systems"
          description: "Show me what systems exist"
```

**Step 2: Verify system exists**

```yaml
Glob:
  pattern: "CLAUDE.md"
  path: "{system_path}"
```

**Step 3: Ask for export details**

```yaml
AskUserQuestion:
  questions:
    - question: "What export mode do you want?"
      header: "Mode"
      multiSelect: false
      options:
        - label: "Full export"
          description: "All files including knowledge, templates, demos"
        - label: "Minimal export"
          description: "Only essential files (CLAUDE.md, agents, tasks, workflows)"
        - label: "Claude-only export"
          description: "Only .claude/ directory for integration into existing project"
```

**Step 4: Confirm export path**

```yaml
AskUserQuestion:
  questions:
    - question: "Export to: {export_path}. Confirm?"
      header: "Confirm"
      multiSelect: false
      options:
        - label: "Yes, export"
          description: "Proceed with export"
        - label: "Change path"
          description: "Let me specify a different path"
        - label: "Cancel"
          description: "Don't export"
```

**Step 5: Execute export**

### Full Export

Copy all directories:
```bash
mkdir -p "{export_path}"
cp -r "{system_path}"/* "{export_path}/"
```

Files included:
- CLAUDE.md
- STATE.yaml
- config.yaml
- README.md
- agents/
- tasks/
- workflows/
- templates/
- checklists/
- knowledge/
- .claude/ (if exists)

### Minimal Export

```bash
mkdir -p "{export_path}"
mkdir -p "{export_path}/agents"
mkdir -p "{export_path}/tasks"
mkdir -p "{export_path}/workflows"

cp "{system_path}/CLAUDE.md" "{export_path}/"
cp "{system_path}/config.yaml" "{export_path}/"
cp "{system_path}/README.md" "{export_path}/"
cp -r "{system_path}/agents/"* "{export_path}/agents/"
cp -r "{system_path}/tasks/"* "{export_path}/tasks/"
cp -r "{system_path}/workflows/"* "{export_path}/workflows/"
```

### Claude-Only Export

For integrating into an existing project:

```bash
mkdir -p "{export_path}/.claude/commands/{SystemName}/tasks"
mkdir -p "{export_path}/.claude/commands/{SystemName}/agents"
mkdir -p "{export_path}/.claude/skills"

# Copy slash commands
cp "{system_path}/.claude/commands/{SystemName}/tasks/"* \
   "{export_path}/.claude/commands/{SystemName}/tasks/"

# Copy agent commands
cp "{system_path}/.claude/commands/{SystemName}/agents/"* \
   "{export_path}/.claude/commands/{SystemName}/agents/"

# Copy skill if exists
cp "{system_path}/.claude/skills/"* "{export_path}/.claude/skills/" 2>/dev/null || true
```

**Step 6: Verify export**

Count files in export destination:

```yaml
Glob:
  pattern: "**/*"
  path: "{export_path}"
```

**Step 7: Report results**

```markdown
## Export Complete

**System:** {system_name}
**Mode:** {export_mode}
**Destination:** `{export_path}`

### Files Exported

| Type | Count |
|------|-------|
| Total files | {N} |
| Agents | {N} |
| Tasks | {N} |
| Workflows | {N} |

### Next Steps

1. Navigate to: `cd {export_path}`
2. Read CLAUDE.md: `cat CLAUDE.md`
3. Start using the system

### Integration (if claude-only)

Add to your project's `.claude/settings.local.json`:

```json
{
  "permissions": {
    "allow": [
      "Skill({system-slug}-core)"
    ]
  }
}
```

---

*Exported by GENESIS v2.0.0*
```

---

**GENESIS v2.0.0** | Export System Utility
