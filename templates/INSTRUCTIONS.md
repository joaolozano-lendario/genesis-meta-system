# Template Engine Instructions

> **GENESIS v2.0.0** - How to Fill Templates

---

## Overview

GENESIS templates use `{{PLACEHOLDER}}` syntax. This document explains:
1. How to identify placeholders
2. Where to get values for each placeholder
3. How to handle conditional sections
4. Examples of filled templates

---

## Placeholder Types

### 1. Simple Placeholders

Format: `{{VARIABLE_NAME}}`

Replace with the actual value directly.

```markdown
# Before
{{SYSTEM_NAME}}

# After
Growth OS
```

### 2. Conditional Sections

Format: `{{#IF_CONDITION}}...{{/IF_CONDITION}}`

Include the section only if the condition is true. Remove entirely if false.

```markdown
# Before
{{#IF_KNOWLEDGE_AREAS}}
knowledge_areas:
  {{#EACH_KNOWLEDGE_AREAS}}
  - {{KNOWLEDGE_AREA}}
  {{/EACH_KNOWLEDGE_AREAS}}
{{/IF_KNOWLEDGE_AREAS}}

# After (if has knowledge areas)
knowledge_areas:
  - Domain modeling
  - Process optimization

# After (if no knowledge areas)
[section completely removed]
```

### 3. Loop Sections

Format: `{{#EACH_ITEMS}}...{{/EACH_ITEMS}}`

Repeat the section for each item in the list.

```markdown
# Before
{{#EACH_AGENTS}}
- `@{{AGENT_ID}}` - {{AGENT_DESCRIPTION}}
{{/EACH_AGENTS}}

# After
- `@orchestrator` - Coordinates workflows
- `@analyzer` - Analyzes data patterns
- `@generator` - Creates outputs
```

---

## Template: agent-template.md

### Purpose
Creates agent definition files for the generated system.

### Key Placeholders

| Placeholder | Source | Example |
|-------------|--------|---------|
| `{{AGENT_NAME}}` | architecture.agents[n].name | "Growth Analyzer" |
| `{{AGENT_ID}}` | architecture.agents[n].id | "growth-analyzer" |
| `{{AGENT_TITLE}}` | Derive from role | "Growth Pattern Analyst" |
| `{{AGENT_ICON}}` | Choose appropriate | "📊" |
| `{{WHEN_TO_USE}}` | architecture.agents[n].phase | "During analysis phase" |
| `{{PERSONA_ROLE}}` | domain-types.yaml personas | "Analytical specialist" |
| `{{PERSONA_STYLE}}` | domain-types.yaml | "Methodical and data-driven" |
| `{{SYSTEM_SLUG}}` | domain_brief.slug | "growth-os" |

### Filling Instructions

1. **Read architecture.yaml** to get agent list and roles
2. **Read knowledge/agent-personas.yaml** to get persona templates
3. **For each agent:**
   - Replace identity placeholders (name, id, title)
   - Fill persona section based on agent type
   - List commands this agent can execute
   - List dependencies (tasks, templates it uses)
4. **Remove unused conditional sections**

### Example Filled Agent

```yaml
agent:
  name: "Growth Analyzer"
  id: "growth-analyzer"
  title: "Growth Pattern Analyst"
  icon: "📊"
  whenToUse: "During weekly review and progress analysis"

persona:
  role: "Analytical specialist focused on growth patterns"
  style: "Methodical, data-driven, insight-focused"
  identity: "I analyze your growth data to surface actionable insights"
  focus: "Pattern recognition, trend analysis, progress tracking"

core_principles:
  - "Data informs decisions, but doesn't replace judgment"
  - "Surface insights, not just metrics"
  - "Focus on actionable patterns"

commands:
  - '*help' - Show available commands
  - '*analyze' - Analyze current growth metrics
  - '*trends' - Identify trends over time
  - '*exit' - Deactivate agent
```

---

## Template: task-template.md

### Purpose
Creates executable task files with inputs, outputs, and validation.

### Key Placeholders

| Placeholder | Source | Example |
|-------------|--------|---------|
| `{{TASK_ID}}` | Generate from name | "analyze-growth" |
| `{{TASK_NAME}}` | Workflow phases | "Analyze Growth Patterns" |
| `{{TASK_PURPOSE}}` | Brief description | "Identify growth patterns" |
| `{{AGENT_ID}}` | Executor agent | "growth-analyzer" |
| `{{WORKFLOW_MODE}}` | interactive/batch | "interactive" |
| `{{ELICIT}}` | true/false | "true" |

### Filling Instructions

1. **Read workflow.yaml** to understand phase this task belongs to
2. **Determine inputs needed:**
   - What data does this task need?
   - Is user input required?
   - What format (string, file, enum)?
3. **Define outputs:**
   - What does this task produce?
   - Where does output go?
   - What format (yaml, md, json)?
4. **Set validation criteria:**
   - How do we know task succeeded?
   - What quality checks apply?
5. **Add checkpoints if needed:**
   - Does this task need human approval?
   - At what step?

### Example Filled Task

```yaml
task-id: analyze-growth
name: "Analyze Growth Patterns"
purpose: "Identify patterns in user's growth data across life areas"
version: 1.0.0
agent: growth-analyzer

workflow-mode: interactive
elicit: true
elicitation-type: guided
user-confirmation-required: false

inputs:
  - name: time_period
    type: enum
    required: true
    options: ["week", "month", "quarter"]
    default: "month"
  - name: focus_areas
    type: array
    required: false
    description: "Specific life areas to analyze"

outputs:
  - path: "analysis/growth-report-{date}.md"
    description: "Growth analysis report"
    format: md

validation:
  success-criteria:
    - "At least 3 patterns identified"
    - "Recommendations provided for each pattern"
    - "Trend direction indicated (up/down/stable)"
```

---

## Template: claude-md-template.md

### Purpose
Creates the main CLAUDE.md file that defines the generated system.

### Key Placeholders

| Placeholder | Source | Example |
|-------------|--------|---------|
| `{{SYSTEM_NAME}}` | domain_brief.name | "Growth OS" |
| `{{SYSTEM_TAGLINE}}` | Derive from purpose | "Personal growth system" |
| `{{SYSTEM_SLUG}}` | Generate from name | "growth-os" |
| `{{SYSTEM_DESCRIPTION}}` | domain_brief.purpose | "Transforms insights..." |
| `{{DOMAIN_TYPE}}` | classification.type | "OPERATIONAL" |
| `{{SLASH_PREFIX}}` | Derive from name | "GrowthOS" |

### Filling Instructions

1. **Start with domain_brief** for name, description, transformation
2. **Use classification** for domain type and depth
3. **List all agents** from architecture
4. **List all slash commands** from tasks
5. **Include framework structure** showing actual files
6. **Add domain-specific rules** if any

### Example Filled CLAUDE.md

```markdown
# Growth OS - Personal Growth Management System

> **IMPORTANTE:** Antes de qualquer acao, LEIA `STATE.yaml`

---

## Overview

Growth OS transforms scattered insights and vague goals into an
organized system for continuous personal growth.

**Domain Type:** OPERATIONAL

**Core Transformation:**
- **De:** Scattered notes, lost insights, unclear goals
- **Para:** Organized weekly actions with measurable progress

---

## Agent System

### Agent Activation
- `@orchestrator` - Coordinates growth workflows
- `@capture-agent` - Captures and processes new inputs
- `@analyzer` - Analyzes patterns and progress
- `@action-agent` - Generates and tracks actions
```

---

## Template: workflow-template.yaml

### Purpose
Creates the main workflow file that orchestrates phases and gates.

### Key Placeholders

| Placeholder | Source | Example |
|-------------|--------|---------|
| `{{WORKFLOW_ID}}` | "main-workflow" | "main-workflow" |
| `{{WORKFLOW_NAME}}` | From system name | "Growth OS Workflow" |
| `{{PHASE_ID}}` | Generate | "P0", "P1", etc. |
| `{{PHASE_NAME}}` | From architecture | "Capture" |
| `{{PHASE_AGENT}}` | Architecture | "capture-agent" |

### Example Filled Workflow

```yaml
workflow:
  id: main-workflow
  name: "Growth OS Weekly Workflow"
  version: 1.0.0
  type: sequential

phases:
  - id: P0
    name: "Capture"
    agent: capture-agent
    tasks:
      - capture-insight
      - process-source
    checkpoint: null

  - id: P1
    name: "Organize"
    agent: orchestrator
    tasks:
      - categorize
      - link-concepts
    checkpoint:
      type: REVIEW
      message: "Review organization before analysis"

  - id: P2
    name: "Analyze"
    agent: analyzer
    tasks:
      - analyze-patterns
      - measure-progress
    checkpoint:
      type: GO_NO-GO
      message: "Approve analysis before generating actions"
```

---

## Template: config-template.yaml

### Purpose
Creates the system configuration file.

### Key Placeholders

| Placeholder | Source | Example |
|-------------|--------|---------|
| `{{SYSTEM_NAME}}` | domain_brief.name | "Growth OS" |
| `{{SYSTEM_SLUG}}` | Generate | "growth-os" |
| `{{VERSION}}` | "1.0.0" | "1.0.0" |
| `{{DOMAIN_TYPE}}` | classification.type | "OPERATIONAL" |

### Example Filled Config

```yaml
system:
  name: "Growth OS"
  slug: "growth-os"
  version: "1.0.0"
  type: "OPERATIONAL"

components:
  agents: 4
  tasks: 8
  workflows: 1
  templates: 2
  checklists: 1

paths:
  agents: "agents/"
  tasks: "tasks/"
  workflows: "workflows/"
  knowledge: "knowledge/"

settings:
  default_checkpoint_type: "REVIEW"
  require_elicitation: true
  parallel_execution: true
```

---

## Template: settings-template.json

### Purpose
Creates the .claude/settings.local.json for the generated system.

### Key Placeholders

| Placeholder | Source | Example |
|-------------|--------|---------|
| `{{SKILL_NAME}}` | From system | "growth-os-core" |
| `{{MCP_SERVERS}}` | If any | ["supabase"] |

### Example Filled Settings

```json
{
  "permissions": {
    "allow": [
      "Skill(growth-os-core)",
      "WebSearch",
      "mcp__ide__getDiagnostics"
    ],
    "deny": [],
    "ask": []
  },
  "enableAllProjectMcpServers": true,
  "enabledMcpjsonServers": []
}
```

---

## Filling Process Summary

### For Each Template:

1. **Identify all placeholders** - Search for `{{` patterns
2. **Map to data sources:**
   - `domain_brief` - User's original description
   - `classification` - P1 output
   - `architecture` - P2 output
   - `knowledge/*.yaml` - Reference data
3. **Fill simple placeholders** with direct values
4. **Evaluate conditionals** - Keep or remove sections
5. **Expand loops** - Repeat for each item
6. **Validate result** - No `{{` should remain

### Quality Checks

After filling any template:
- [ ] No `{{` placeholders remain
- [ ] All file paths are valid
- [ ] All references point to existing components
- [ ] YAML is valid syntax
- [ ] Markdown renders correctly

---

## Common Mistakes

### DON'T: Leave placeholders
```markdown
# Bad
{{SYSTEM_NAME}} uses {{AGENT_COUNT}} agents
```

### DO: Fill all values
```markdown
# Good
Growth OS uses 4 agents
```

### DON'T: Keep unused conditionals
```yaml
# Bad
{{#IF_MENTAL_MODELS}}
mental_models:
{{/IF_MENTAL_MODELS}}
```

### DO: Remove entire section if not applicable
```yaml
# Good
[section removed entirely]
```

### DON'T: Reference non-existent files
```yaml
# Bad
dependencies:
  tasks:
    - non-existent-task.md  # File doesn't exist!
```

### DO: Only reference files that will be created
```yaml
# Good
dependencies:
  tasks:
    - capture-insight.md  # Will be created
```

---

*GENESIS v2.0.0 - Template Instructions*
*Use these guidelines when filling templates during P3-P6*
