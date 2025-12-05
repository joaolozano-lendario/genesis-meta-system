# GENESIS Architecture

> Design interno do meta-sistema GENESIS.

---

## Overview

GENESIS e um **meta-sistema** que gera sistemas Claude Code Native. Sua arquitetura segue principios de:

- **Separacao de Responsabilidades** - Cada componente tem papel claro
- **Estado Externalizado** - Estado em YAML, nao em memoria
- **Checkpoints Estrategicos** - Validacao humana em momentos criticos
- **Paralelismo** - Tasks independentes executam em paralelo

---

## Diagrama de Alto Nivel

```
┌─────────────────────────────────────────────────────────────────┐
│                        GENESIS                                   │
├─────────────────────────────────────────────────────────────────┤
│  ┌─────────────┐    ┌─────────────┐    ┌─────────────┐         │
│  │   Claude    │    │   Skills    │    │  Commands   │         │
│  │    Code     │◄───│  genesis-   │◄───│  /GENESIS:  │         │
│  │    CLI      │    │   core      │    │   tasks:*   │         │
│  └─────────────┘    └─────────────┘    └─────────────┘         │
│         │                  │                  │                  │
│         ▼                  ▼                  ▼                  │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │                    ORCHESTRATOR                          │   │
│  │  @meta-orchestrator - Coordena pipeline de geracao       │   │
│  └─────────────────────────────────────────────────────────┘   │
│         │                                                       │
│         ▼                                                       │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │                      PIPELINE                            │   │
│  │  P0 → P1 → P2 → P3 → P4 → P5 → P6 → P7 → P8             │   │
│  │  └G0  └G1  └G2  └G3       └G6       └G7  └G8            │   │
│  └─────────────────────────────────────────────────────────┘   │
│         │                                                       │
│         ▼                                                       │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │                     AGENTS                               │   │
│  │  domain-analyst │ system-architect │ component-generator │   │
│  │                 │ system-validator │                     │   │
│  └─────────────────────────────────────────────────────────┘   │
│         │                                                       │
│         ▼                                                       │
│  ┌─────────────────────────────────────────────────────────┐   │
│  │                     OUTPUT                               │   │
│  │  CLAUDE.md │ agents/ │ tasks/ │ workflows/ │ config     │   │
│  └─────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────┘
```

---

## Componentes Principais

### 1. Entry Points

**Slash Commands** (`.claude/commands/GENESIS/tasks/`)
```
/GENESIS:tasks:generate-system   - Iniciar geracao
/GENESIS:tasks:validate-system   - Validar sistema
/GENESIS:tasks:resume-generation - Retomar
/GENESIS:tasks:check-status      - Ver status
/GENESIS:tasks:abort-generation  - Abortar
```

**Skill** (`.claude/skills/genesis-core.md`)
- Carrega conhecimento automaticamente
- Define comportamentos padrao
- Ativa agents e workflows

### 2. Orchestrator

**@meta-orchestrator** coordena o pipeline:

```yaml
responsibilities:
  - Interpretar intent do usuario
  - Rotear para agent correto
  - Gerenciar estado entre fases
  - Enforcar checkpoints
  - Consolidar outputs

location: .claude/commands/GENESIS/agents/meta-orchestrator.md
```

### 3. Agents

| Agent | Responsabilidade | Fases |
|-------|-----------------|-------|
| domain-analyst | Interpretar e classificar dominio | P0, P1 |
| system-architect | Desenhar arquitetura | P2, P3, P4 |
| component-generator | Gerar componentes | P5, P6, P7 |
| system-validator | Validar qualidade | P8 |

### 4. Tasks

22 tasks organizadas por fase:

```
tasks/
├── 00-interpret/         # P0: Interpretar brief
│   └── interpret-domain-brief.md
├── 01-classify/          # P1: Classificar dominio
│   └── classify-domain.md
├── 02-structure/         # P2: Estruturar sistema
│   ├── design-structure.md
│   └── define-phases.md
├── 03-agents/            # P3: Definir agents
│   └── define-agents.md
├── 04-workflows/         # P4: Desenhar workflows
│   └── design-workflows.md
├── 05-tasks/             # P5: Definir tasks
│   └── define-tasks.md
├── 06-support/           # P6: Criar suporte
│   ├── create-templates.md
│   ├── create-checklists.md
│   └── create-knowledge.md
├── 07-generate/          # P7: Gerar arquivos
│   ├── generate-all.md
│   ├── generate-claude-md.md
│   ├── generate-agents.md
│   ├── generate-tasks.md
│   ├── generate-workflows.md
│   ├── generate-config.md
│   └── generate-settings.md
└── 08-validate/          # P8: Validar sistema
    ├── validate-system.md
    ├── validate-completeness.md
    ├── validate-consistency.md
    ├── validate-principles.md
    └── generate-summary.md
```

### 5. Knowledge Base

12 arquivos de conhecimento:

```
knowledge/
├── domain-types.yaml           # Tipos de dominio
├── classification-criteria.yaml # Criterios de classificacao
├── generation-rules.yaml        # Regras de geracao
├── validation-criteria.yaml     # Criterios de validacao
├── component-taxonomy.yaml      # Taxonomia de componentes
├── best-practices.yaml          # Melhores praticas
├── anti-patterns.yaml           # Anti-patterns a evitar
├── principles-reference.md      # P1-P20 principios
├── quality-thresholds.yaml      # Thresholds de qualidade
├── output-formats.yaml          # Formatos de output
├── elicitation-patterns.yaml    # Patterns AskUserQuestion
└── task-tool-patterns.yaml      # Patterns de paralelismo
```

---

## Pipeline de Geracao

### Fluxo de Dados

```
Domain Brief (YAML)
       │
       ▼
┌──────────────┐
│ P0: INTERPRET│──► Requirements (structured)
└──────────────┘
       │ G0: Review
       ▼
┌──────────────┐
│ P1: CLASSIFY │──► Domain Type + Justification
└──────────────┘
       │ G1: GO/NO-GO
       ▼
┌──────────────┐
│ P2: STRUCTURE│──► System Blueprint
└──────────────┘
       │ G2: GO/NO-GO
       ▼
┌──────────────┐
│ P3: AGENTS   │──► Agent Definitions
└──────────────┘
       │ G3: Review
       ▼
┌──────────────┐
│ P4: WORKFLOWS│──► Workflow Definitions
└──────────────┘
       │
       ▼
┌──────────────┐
│ P5: TASKS    │──► Task Definitions
└──────────────┘
       │
       ▼
┌──────────────┐
│ P6: SUPPORT  │──► Templates, Checklists, Knowledge
└──────────────┘
       │ G6: Review
       ▼
┌──────────────┐
│ P7: GENERATE │──► All Files Written
└──────────────┘
       │ G7: GO/NO-GO
       ▼
┌──────────────┐
│ P8: VALIDATE │──► Validation Report
└──────────────┘
       │ G8: Approval
       ▼
  Sistema Gerado
```

### Checkpoints (Gates)

| Gate | Fase | Tipo | Proposito |
|------|------|------|-----------|
| G0 | P0 | REVIEW | Confirmar entendimento do brief |
| G1 | P1 | GO/NO-GO | Aprovar classificacao |
| G2 | P2 | GO/NO-GO | Aprovar arquitetura |
| G3 | P3 | REVIEW | Revisar agents |
| G6 | P6 | REVIEW | Revisar suporte |
| G7 | P7 | GO/NO-GO | Ultima chance antes de gerar |
| G8 | P8 | APPROVAL | Aprovacao final |

---

## Estado e Persistencia

### STATE.yaml

Estado central do sistema:

```yaml
system:
  name: "GENESIS"
  version: "0.5.0"
  status: "IN_DEVELOPMENT"

current:
  phase: "IMPLEMENTATION"
  milestone: "M3"
  next_action: "..."

components:
  agents: {total: 5, implemented: 5, complete: true}
  tasks: {total: 22, implemented: 22, complete: true}
  # ...

scores:
  overall: 91
  target: 89
```

### genesis-state.yaml (por geracao)

Estado de cada geracao:

```yaml
generation:
  id: "gen-20251204-001"
  status: "IN_PROGRESS"
  current_phase: "P3"
  checkpoints_passed: ["G0", "G1", "G2"]

inputs:
  domain_brief: {...}

outputs:
  phase_0: {completed: true, files: [...]}
  phase_1: {completed: true, classification: "COGNITIVE"}
  # ...
```

---

## Principios de Design

### P1: Paralelismo
Tasks independentes executam em paralelo:
```yaml
# Exemplo: P6 pode executar em paralelo
parallel_tasks:
  - create-templates
  - create-checklists
  - create-knowledge
```

### P2: Estado Externo
Todo estado em arquivos YAML:
- Facilita debug
- Permite resume
- Auditavel

### P4: Checkpoints Estrategicos
Validacao humana em decisoes criticas:
- Evita retrabalho
- Garante alinhamento
- Melhora qualidade

### P12: Elicitacao Obrigatoria
Sempre clarificar antes de executar:
```yaml
elicitation_points:
  - domain_brief: "Antes de interpretar"
  - classification: "Antes de confirmar tipo"
  - architecture: "Antes de estruturar"
```

---

## Estrutura de Diretorios

```
expansion-packs/meta-sistema/
├── STATE.yaml              # Estado central
├── CLAUDE.md               # Instrucoes para Claude
├── ROADMAP.md              # Timeline
├── config.yaml             # Configuracao
│
├── BACKLOG/                # Epics e stories
│   ├── epic-01-*.md
│   ├── epic-02-*.md
│   ├── epic-03-*.md
│   └── epic-04-*.md
│
├── agents/                 # Definicoes de agents
├── tasks/                  # Definicoes de tasks
├── workflows/              # Workflows
├── templates/              # Templates de output
├── checklists/             # Checklists
├── knowledge/              # Base de conhecimento
├── hooks/                  # Hooks de automacao
├── ops/                    # SOPs e operacoes
└── docs/                   # Documentacao

.claude/
├── commands/GENESIS/
│   ├── tasks/              # Slash commands
│   └── agents/             # Meta-orchestrator
├── skills/
│   └── genesis-core.md     # Skill principal
└── settings.local.json     # Permissoes
```

---

## Qualidade e Validacao

### Metricas

| Metrica | Calculo | Threshold |
|---------|---------|-----------|
| Completeness | arquivos_criados / arquivos_esperados | >= 95% |
| Consistency | referencias_validas / total_referencias | = 100% |
| Principles | principios_seguidos / principios_aplicaveis | >= 90% |
| Overall | media_ponderada(C, Co, P) | >= 89% |

### Processo de Validacao

1. **Estrutural** - Arquivos existem?
2. **Sintaxe** - YAML/MD validos?
3. **Referencias** - Links funcionam?
4. **Principios** - Segue P1-P20?
5. **Completude** - Nada faltando?

---

## Extensibilidade

### Adicionar Novo Tipo de Dominio

1. Editar `knowledge/domain-types.yaml`
2. Adicionar criterios em `classification-criteria.yaml`
3. Criar templates especificos se necessario

### Adicionar Nova Fase

1. Criar diretorio `tasks/XX-phase/`
2. Criar task(s) da fase
3. Atualizar workflow principal
4. Adicionar checkpoint se necessario

### Adicionar Novo Agent

1. Criar arquivo em `agents/`
2. Atualizar meta-orchestrator
3. Mapear para fases relevantes

---

## Decisoes de Design

### Por que 8 fases?

Equilibrio entre granularidade e gerenciabilidade:
- Cada fase tem proposito claro
- Checkpoints em momentos naturais
- Permite resume granular

### Por que YAML para estado?

- Human-readable
- Git-friendly
- Facil parse
- Suporta estruturas complexas

### Por que tantos checkpoints?

- Custo de retrabalho e alto
- Usuario deve ter controle
- Qualidade > Velocidade

---

*GENESIS Architecture v0.5.0*
