---
task-id: generate-settings
name: "Generate Settings File"
purpose: "Generate the .claude/settings.local.json for the target system"
version: "1.0.0"
agent: component-generator

workflow-mode: batch
elicit: false
elicitation-type: minimal
user-confirmation-required: false

prerequisites:
  - "System slug defined"
  - "Skills identified"

inputs:
  - name: parsed_brief
    type: file
    required: true
    description: "Parsed domain brief with slug"
  - name: agents
    type: file
    required: true
    description: "Agent specifications"
  - name: architecture
    type: file
    required: true
    description: "System architecture"

outputs:
  - path: "outputs/systems/{slug}/.claude/settings.local.json"
    description: "Claude Code settings file"
    format: json

validation:
  success-criteria:
    - "Valid JSON syntax"
    - "Permissions configured"
    - "Skills listed"

dependencies:
  tasks:
    - generate-all  # Invoked by
  templates:
    - templates/system-output/settings-template.json
  checklists: []
  knowledge: []

human_checkpoint: false
checkpoint_type: null
---

# Generate Settings File

## Purpose

Generate the settings.local.json that configures Claude Code permissions and auto-approved tools for the target system.

## When to Use

**Use this task when:**
- Invoked by generate-all
- System slug is defined
- Ready to configure Claude Code integration

**Do NOT use when:**
- Slug not yet defined
- Modifying existing settings (use edit directly)

---

## Settings File Structure

```json
{
  "permissions": {
    "allow": [
      "Skill({system-slug})",
      "Bash(npm run build:*)",
      "Bash(npm run test:*)",
      "Bash(git init:*)",
      "Bash(git add:*)",
      "Bash(git commit:*)",
      "mcp__ide__getDiagnostics"
    ],
    "deny": []
  },
  "model": {
    "default": "sonnet",
    "opus_for": [
      "complex-analysis",
      "architecture-design"
    ]
  },
  "behavior": {
    "auto_approve_reads": true,
    "auto_approve_edits": false,
    "require_confirmation_for": [
      "git push",
      "npm publish",
      "destructive-operations"
    ]
  }
}
```

---

## Permission Categories

### Skill Permissions
```json
{
  "permissions": {
    "allow": [
      "Skill({system-slug})",
      "Skill({system-slug}-{feature})"
    ]
  }
}
```

### Bash Permissions
```json
{
  "permissions": {
    "allow": [
      "Bash(npm run *:*)",
      "Bash(git *:*)",
      "Bash(mkdir:*)",
      "Bash(ls:*)",
      "Bash(cat:*)"
    ]
  }
}
```

### Domain-Specific Permissions

**COGNITIVE Domain:**
```json
{
  "permissions": {
    "allow": [
      "WebFetch(domain:research-sources)",
      "WebSearch"
    ]
  }
}
```

**CREATIVE Domain:**
```json
{
  "permissions": {
    "allow": [
      "Bash(npm run build:*)",
      "Bash(npm run preview:*)"
    ]
  }
}
```

**TECHNICAL Domain:**
```json
{
  "permissions": {
    "allow": [
      "Bash(npm run test:*)",
      "Bash(npm run lint:*)",
      "Bash(npx tsc:*)",
      "mcp__ide__getDiagnostics"
    ]
  }
}
```

**OPERATIONAL Domain:**
```json
{
  "permissions": {
    "allow": [
      "Bash(npm run report:*)",
      "Bash(npm run metrics:*)"
    ]
  }
}
```

---

## Generation Process

```python
def generate_settings(brief, agents, architecture):
    system_slug = brief.slug

    # Base permissions
    permissions = [
        f"Skill({system_slug})"
    ]

    # Add domain-specific permissions
    domain_perms = get_domain_permissions(architecture.domain_type)
    permissions.extend(domain_perms)

    # Add agent-specific permissions
    for agent in agents:
        if agent.requires_permissions:
            permissions.extend(agent.permissions)

    # Build settings object
    settings = {
        "permissions": {
            "allow": permissions,
            "deny": []
        },
        "model": {
            "default": "sonnet",
            "opus_for": get_opus_tasks(architecture)
        },
        "behavior": {
            "auto_approve_reads": True,
            "auto_approve_edits": False,
            "require_confirmation_for": get_dangerous_ops()
        }
    }

    return json.dumps(settings, indent=2)
```

---

## Model Configuration

```json
{
  "model": {
    "default": "sonnet",
    "opus_for": [
      "complex-analysis-tasks",
      "architecture-design-tasks",
      "synthesis-tasks"
    ],
    "haiku_for": [
      "simple-lookups",
      "file-organization",
      "quick-validations"
    ]
  }
}
```

### Model Selection Rules
- **Opus:** Complex reasoning, architecture, synthesis
- **Sonnet:** Standard tasks, generation, validation
- **Haiku:** Quick lookups, simple operations

---

## Behavior Configuration

```json
{
  "behavior": {
    "auto_approve_reads": true,
    "auto_approve_edits": false,
    "require_confirmation_for": [
      "git push",
      "npm publish",
      "rm -rf",
      "database operations"
    ],
    "never_auto_approve": [
      "force push",
      "production deploys",
      "credential operations"
    ]
  }
}
```

---

## Validation

Ensure settings are valid:

```python
def validate_settings(settings_json):
    # Parse JSON
    settings = json.loads(settings_json)

    # Check required fields
    assert "permissions" in settings
    assert "allow" in settings["permissions"]

    # Validate permission format
    for perm in settings["permissions"]["allow"]:
        assert is_valid_permission(perm)

    return True
```

---

## Success Criteria Checklist

- [ ] Valid JSON syntax
- [ ] Skill permission included
- [ ] Domain-specific permissions added
- [ ] Model configuration set
- [ ] Behavior rules defined
- [ ] No dangerous auto-approvals

---

## Error Handling

### Invalid JSON
**Symptom:** Settings fail to parse
**Cause:** JSON syntax error
**Resolution:** Validate and fix syntax

### Missing Skill
**Symptom:** Skill not in permissions
**Cause:** Skill not generated yet
**Resolution:** Add skill permission manually

---

## Notes

- **Parallel Safe:** Can run in parallel with other generate tasks
- **Security:** Never auto-approve dangerous operations
- **Model Costs:** Consider cost implications of opus_for tasks

---

## Related Tasks

- `generate-all` - Parent: invokes this task
- `generate-config` - Related: system configuration
- `generate-claude-md` - Related: references settings
