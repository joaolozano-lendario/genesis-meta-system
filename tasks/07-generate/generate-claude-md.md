---
task-id: generate-claude-md
name: "Generate CLAUDE.md"
purpose: "Generate the main CLAUDE.md instruction file for the target system"
version: "1.0.0"
agent: component-generator

workflow-mode: batch
elicit: false
elicitation-type: minimal
user-confirmation-required: false

prerequisites:
  - "All specifications complete"
  - "System architecture finalized"

inputs:
  - name: architecture
    type: file
    required: true
    description: "System architecture specification"
  - name: domain_brief
    type: file
    required: true
    description: "Original parsed domain brief"
  - name: agents
    type: file
    required: true
    description: "Agent specifications"
  - name: workflows
    type: file
    required: true
    description: "Workflow specifications"
  - name: domain_classification
    type: file
    required: true
    description: "Domain classification"

outputs:
  - path: "outputs/systems/{slug}/CLAUDE.md"
    description: "Main instruction file for Claude"
    format: md

validation:
  success-criteria:
    - "All sections populated"
    - "No placeholder values"
    - "Commands documented"
    - "Principles included"

dependencies:
  tasks:
    - generate-all  # Invoked by
  templates:
    - templates/system-output/claude-md-template.md
  checklists: []
  knowledge:
    - knowledge/principles-reference.md

human_checkpoint: false
checkpoint_type: null
---

# Generate CLAUDE.md

## Purpose

Generate the main CLAUDE.md file that instructs Claude how to operate within the target system. This is the most critical file in any Claude Code Native system.

## When to Use

**Use this task when:**
- Invoked by generate-all
- All specifications complete
- Ready to generate core file

**Do NOT use when:**
- Specifications incomplete
- Modifying existing CLAUDE.md (use edit directly)

---

## The Process

```
┌─────────────────────────────────────────────────────────────────┐
│                    GENERATE CLAUDE.MD FLOW                      │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  [Load Template]──►[Populate Sections]──►[Validate]──►[Write]  │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## CLAUDE.md Structure

Generate CLAUDE.md with these sections:

### 1. Header and Overview
```markdown
# {System Name}

> **Purpose:** {One-line purpose from brief}
> **Domain Type:** {COGNITIVE | CREATIVE | TECHNICAL | OPERATIONAL | HYBRID}
> **Version:** 1.0.0

---

## Overview

{2-3 paragraph description of what this system does, its core transformation,
and its primary use cases. Written in clear, actionable language.}

**Core Transformation:**
- **From:** {Input description}
- **To:** {Output description}
```

### 2. Quick Start
```markdown
## Quick Start

### First Time Setup
1. {Setup step 1}
2. {Setup step 2}

### Common Commands
```bash
# Primary command
/{SystemSlug}:tasks:{main-command}

# Check status
/{SystemSlug}:tasks:check-status

# Get help
@{main-agent}
```

### Typical Workflow
1. {Step 1}
2. {Step 2}
3. {Step 3}
```

### 3. System Architecture
```markdown
## Architecture

### Phases
| Phase | Name | Purpose | Agent |
|-------|------|---------|-------|
| P0 | {name} | {purpose} | {agent} |
| P1 | {name} | {purpose} | {agent} |
...

### Gates
| Gate | After | Type | Purpose |
|------|-------|------|---------|
| G0 | P0 | {type} | {purpose} |
| G1 | P1 | {type} | {purpose} |
...
```

### 4. Agents
```markdown
## Agents

### @{agent-1-id}
**Role:** {role}
**Phases:** {phases}

{Brief description of what this agent does}

### @{agent-2-id}
**Role:** {role}
**Phases:** {phases}

{Brief description of what this agent does}

...
```

### 5. Commands
```markdown
## Commands

### Slash Commands
| Command | Description |
|---------|-------------|
| `/{slug}:tasks:{command-1}` | {description} |
| `/{slug}:tasks:{command-2}` | {description} |
...

### Agent Activation
| Agent | Command |
|-------|---------|
| {agent-name} | `@{agent-id}` |
...
```

### 6. File Structure
```markdown
## File Structure

```
{slug}/
├── .claude/
│   ├── commands/{SystemName}/
│   │   ├── tasks/
│   │   └── agents/
│   └── skills/
├── agents/
├── tasks/
├── workflows/
├── templates/
├── checklists/
├── knowledge/
├── config.yaml
└── CLAUDE.md
```
```

### 7. Workflows
```markdown
## Workflows

### Main Workflow
{Description of primary workflow}

```
{ASCII diagram of workflow}
```

### Phase Details
| Phase | Entry | Tasks | Exit |
|-------|-------|-------|------|
| P0 | {entry} | {tasks} | {exit} |
...
```

### 8. Principles
```markdown
## Principles

This system follows these core principles:

### From GENESIS
- **P1 (Parallelism-First):** {How applied}
- **P4 (Checkpoints-Strategic):** {How applied}
- **P12 (Clarify-Before-Execute):** {How applied}

### Domain-Specific
- **{Principle 1}:** {Description}
- **{Principle 2}:** {Description}
```

### 9. Configuration
```markdown
## Configuration

### config.yaml
Key configuration options:

| Setting | Default | Description |
|---------|---------|-------------|
| {setting} | {value} | {description} |
...

### settings.local.json
```json
{
  "permissions": {
    "allow": [
      "Skill({slug})"
    ]
  }
}
```
```

### 10. Troubleshooting
```markdown
## Troubleshooting

### Common Issues

**Issue:** {Issue description}
**Solution:** {Resolution steps}

**Issue:** {Issue description}
**Solution:** {Resolution steps}

### Getting Help
- Check documentation in `docs/`
- Review logs in `logs/`
- Activate @{support-agent} for guidance
```

### 11. Footer
```markdown
---

*Generated by GENESIS Meta-System*
*Version: 1.0.0*
*Domain: {domain_type}*
```

---

## Generation Rules

1. **No Placeholders:** All `{...}` must be replaced
2. **Accurate Commands:** Commands must match actual files
3. **Valid References:** All @agent and /{command} must exist
4. **Consistent Naming:** Follow slug/name conventions
5. **Complete Sections:** No empty sections

---

## Template Variables

```yaml
variables:
  # From domain brief
  SYSTEM_NAME: "{From parsed_brief.name}"
  SYSTEM_SLUG: "{From parsed_brief.slug}"
  DESCRIPTION: "{From parsed_brief.description}"
  CORE_TRANSFORMATION: "{From parsed_brief.core_transformation}"

  # From classification
  DOMAIN_TYPE: "{From domain_classification.type}"

  # From architecture
  PHASES: "{From architecture.phases}"
  GATES: "{From architecture.gates}"

  # From agents
  AGENTS: "{From agents.yaml}"

  # From workflows
  WORKFLOWS: "{From workflows/}"

  # Generated
  TIMESTAMP: "{Current timestamp}"
  VERSION: "1.0.0"
```

---

## Success Criteria Checklist

- [ ] All sections populated
- [ ] No placeholder values (`{...}`)
- [ ] Commands are accurate
- [ ] Agents are documented
- [ ] Phases are listed
- [ ] File structure is correct
- [ ] Principles included
- [ ] Valid markdown syntax

---

## Error Handling

### Missing Template
**Symptom:** Template file not found
**Cause:** templates/system-output/ incomplete
**Resolution:** Use inline template as fallback

### Invalid References
**Symptom:** Commands reference non-existent files
**Cause:** Mismatch between CLAUDE.md and actual files
**Resolution:** Regenerate after all files exist

---

## Notes

- **Critical File:** CLAUDE.md is the entry point for Claude
- **Must Be Accurate:** Inaccurate instructions cause failures
- **Keep Updated:** Regenerate if system changes

---

## Related Tasks

- `generate-all` - Parent: invokes this task
- `generate-agents` - Related: provides agent info
- `generate-config` - Related: provides config info
