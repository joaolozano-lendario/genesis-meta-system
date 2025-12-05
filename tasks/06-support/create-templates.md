---
task-id: create-templates
name: "Create System Templates"
purpose: "Generate output templates for the target system"
version: "1.0.0"
agent: component-generator

workflow-mode: batch
elicit: false
elicitation-type: minimal
user-confirmation-required: false

prerequisites:
  - "Phase 5 Task Definition complete"
  - "tasks_spec.yaml exists"
  - "agents.yaml exists"

inputs:
  - name: tasks_spec
    type: file
    required: true
    description: "Task specifications from Phase 5"
  - name: agents
    type: file
    required: true
    description: "Agent specifications"
  - name: domain_classification
    type: file
    required: true
    description: "Domain type for template customization"
  - name: architecture
    type: file
    required: true
    description: "System architecture"

outputs:
  - path: ".meta-sistema/support/templates/"
    description: "Directory with generated templates"
    format: md
  - path: ".meta-sistema/support/templates-index.yaml"
    description: "Index of all templates"
    format: yaml

validation:
  success-criteria:
    - "Templates for all task outputs"
    - "Templates follow GENESIS format"
    - "No placeholder values"
    - "Templates index generated"

dependencies:
  tasks:
    - define-tasks
  templates:
    - templates/system-output/task-template.md
    - templates/system-output/agent-template.md
    - templates/system-output/workflow-template.yaml
  checklists: []
  knowledge:
    - knowledge/template-patterns.yaml

human_checkpoint: false
checkpoint_type: null
---

# Create System Templates

## Purpose

Generate output templates that the target system will use to produce its artifacts. Templates ensure consistency across all outputs and encode domain-specific formatting requirements.

## When to Use

**Use this task when:**
- Task specifications are complete
- Domain type is known
- Ready to generate support files

**Do NOT use when:**
- Tasks not yet defined
- Template modification needed (use modify-template)
- Generating actual outputs (that's Phase 7)

---

## The Process

```
┌─────────────────────────────────────────────────────────────────┐
│                    CREATE TEMPLATES FLOW                        │
├─────────────────────────────────────────────────────────────────┤
│                                                                 │
│  [Task Specs]───►[Identify Template Needs]                     │
│                                                                 │
│  [Domain Type]──►[Template Patterns]──►[Template Generation]   │
│                                                                 │
│  [GENESIS Templates]──►[Customization]──►[Domain Templates]    │
│                                                                 │
│                          │                                      │
│                          ▼                                      │
│              [templates/ + templates-index.yaml]               │
│                                                                 │
└─────────────────────────────────────────────────────────────────┘
```

---

## Step 1: Identify Template Needs

Analyze task outputs to determine required templates:

```python
def identify_template_needs(tasks_spec):
    templates_needed = []

    for task in tasks_spec.tasks:
        for output in task.outputs:
            if needs_template(output):
                templates_needed.append({
                    'task': task.id,
                    'output': output.name,
                    'format': output.format,
                    'template_id': generate_template_id(output)
                })

    return deduplicate(templates_needed)
```

### Template Categories

| Category | Purpose | Examples |
|----------|---------|----------|
| Output Templates | Structure for task outputs | parsed_brief.yaml, classification.yaml |
| Report Templates | Human-readable reports | summary.md, validation_report.md |
| Config Templates | Configuration files | config.yaml, settings.json |
| Component Templates | System components | agent.md, task.md, workflow.yaml |

---

## Step 2: Load Base Templates

Load GENESIS templates to use as base:

```yaml
# Base templates from GENESIS
base_templates:
  - source: templates/system-output/task-template.md
    use_for: [task definitions]

  - source: templates/system-output/agent-template.md
    use_for: [agent definitions]

  - source: templates/system-output/workflow-template.yaml
    use_for: [workflow definitions]

  - source: templates/system-output/config-template.yaml
    use_for: [system config]

  - source: templates/system-output/claude-md-template.md
    use_for: [CLAUDE.md]

  - source: templates/system-output/settings-template.json
    use_for: [settings.local.json]
```

---

## Step 3: Generate Domain-Specific Templates

For each template need, generate customized template:

### Output Template Generation

```yaml
# Template for: parsed_brief.yaml
template:
  id: parsed-brief-template
  name: "Parsed Brief Template"
  format: yaml
  use_in_task: parse-domain-brief

  content: |
    # Parsed Domain Brief
    # Generated by: {system_name}
    # Task: parse-domain-brief

    domain_brief:
      name: "{{DOMAIN_NAME}}"
      slug: "{{DOMAIN_SLUG}}"
      description: "{{DESCRIPTION}}"
      domain_type: "{{DOMAIN_TYPE}}"
      core_transformation: "{{TRANSFORMATION}}"

    requirements:
      functional:
        {{#EACH FUNCTIONAL_REQUIREMENTS}}
        - "{{REQUIREMENT}}"
        {{/EACH}}

      non_functional:
        {{#EACH NON_FUNCTIONAL_REQUIREMENTS}}
        - "{{REQUIREMENT}}"
        {{/EACH}}

    context:
      target_audience: "{{TARGET_AUDIENCE}}"
      existing_systems: []
      reference_systems: []

    metadata:
      parsed_at: "{{TIMESTAMP}}"
      parser_version: "1.0.0"
```

### Report Template Generation

```yaml
# Template for: validation_report.md
template:
  id: validation-report-template
  name: "Validation Report Template"
  format: md
  use_in_task: validate-system

  content: |
    # System Validation Report

    **System:** {{SYSTEM_NAME}}
    **Generated:** {{TIMESTAMP}}
    **Validator:** system-validator

    ## Summary

    | Metric | Score | Threshold | Status |
    |--------|-------|-----------|--------|
    | Completeness | {{COMPLETENESS}}% | ≥95% | {{STATUS}} |
    | Consistency | {{CONSISTENCY}}% | =100% | {{STATUS}} |
    | Principles | {{PRINCIPLES}}% | ≥90% | {{STATUS}} |

    ## Overall Result

    **{{RESULT}}**: {{RECOMMENDATION}}

    ## Details

    {{#EACH VALIDATION_ITEMS}}
    ### {{ITEM_NAME}}
    - Status: {{STATUS}}
    - Notes: {{NOTES}}
    {{/EACH}}

    ---
    *Validated by GENESIS system-validator*
```

---

## Step 4: Domain-Specific Customization

Customize templates based on domain type:

### COGNITIVE Domain Templates
```yaml
cognitive_templates:
  - id: analysis-template
    purpose: "Pattern analysis output"
    fields: [patterns, insights, confidence, evidence]

  - id: synthesis-template
    purpose: "Synthesis output"
    fields: [model, framework, relationships]

  - id: fidelity-check-template
    purpose: "Fidelity validation"
    fields: [original, generated, match_score, discrepancies]
```

### CREATIVE Domain Templates
```yaml
creative_templates:
  - id: concept-template
    purpose: "Creative concept"
    fields: [concept, rationale, mood, references]

  - id: design-brief-template
    purpose: "Design specifications"
    fields: [specs, constraints, deliverables]

  - id: critique-template
    purpose: "Design critique"
    fields: [strengths, weaknesses, suggestions]
```

### TECHNICAL Domain Templates
```yaml
technical_templates:
  - id: architecture-doc-template
    purpose: "Architecture documentation"
    fields: [components, interfaces, dependencies]

  - id: api-spec-template
    purpose: "API specification"
    fields: [endpoints, schemas, examples]

  - id: test-report-template
    purpose: "Test results"
    fields: [passed, failed, coverage]
```

### OPERATIONAL Domain Templates
```yaml
operational_templates:
  - id: process-map-template
    purpose: "Process documentation"
    fields: [steps, actors, systems, metrics]

  - id: optimization-report-template
    purpose: "Optimization analysis"
    fields: [current, proposed, impact, effort]

  - id: metrics-dashboard-template
    purpose: "Metrics display"
    fields: [kpis, trends, alerts]
```

---

## Step 5: Generate Template Index

Create index of all templates:

```yaml
# .meta-sistema/support/templates-index.yaml
templates_index:
  total_templates: N
  by_category:
    output: X
    report: Y
    config: Z
    component: W

  templates:
    - id: parsed-brief-template
      file: templates/parsed-brief-template.yaml
      format: yaml
      category: output
      use_in: [parse-domain-brief]

    - id: validation-report-template
      file: templates/validation-report-template.md
      format: md
      category: report
      use_in: [validate-system]

    # Continue for all templates...

  by_task:
    parse-domain-brief: [parsed-brief-template]
    validate-system: [validation-report-template]
    # Continue for all tasks...

  by_format:
    yaml: [...]
    md: [...]
    json: [...]
```

---

## Success Criteria Checklist

- [ ] All task outputs have templates
- [ ] Templates follow GENESIS format
- [ ] Domain-specific customizations applied
- [ ] No placeholder values in templates
- [ ] Template index generated
- [ ] Templates are valid (parseable)

---

## Error Handling

### Missing Base Template
**Symptom:** Cannot find GENESIS template
**Cause:** Template path incorrect
**Resolution:** Verify path in templates/system-output/

### Invalid Template Syntax
**Symptom:** Template fails to parse
**Cause:** Malformed template content
**Resolution:** Validate YAML/Markdown syntax

### Template Collision
**Symptom:** Duplicate template IDs
**Cause:** Same ID generated for different templates
**Resolution:** Make template IDs unique

---

## Notes

- **Parallel Execution:** Can run in parallel with create-checklists and create-knowledge
- **Template Variables:** Use consistent naming convention
- **Format Validation:** Validate each template before adding to index

---

## Related Tasks

- `define-tasks` - Prerequisite: provides task output needs
- `create-checklists` - Parallel: other support file creation
- `create-knowledge` - Parallel: other support file creation
- `generate-all` - Uses templates for file generation
