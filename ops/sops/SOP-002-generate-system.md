# SOP-002: Generate System Protocol

> **Propósito**: Procedimento completo para gerar um novo sistema Claude Code Native usando GENESIS.
>
> **Versão**: 1.0
> **Criado**: 2025-12-04
> **Princípios aplicados**: P1 (Parallelism), P4 (Checkpoints), P10 (Output-Driven), P12 (Clarify-Before-Execute), P13 (Structured SOP), P18 (Elicitation-Non-Negotiable), P19 (SOP Depth)

---

## Quando Usar

- Quando o usuário solicita criação de um novo sistema
- Quando recebido um domain brief para processamento
- Quando invocado via slash command `/GENESIS:tasks:generate-system`

---

## PRÉ-REQUISITOS

```markdown
□ SOP-001 (Session Start) completado
□ Domain brief disponível (do usuário)
□ Output directory definido: outputs/systems/{slug}/
□ Acesso a knowledge/ para consulta de patterns
□ Acesso a templates/ para geração
```

---

## PIPELINE COMPLETO

### ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
### PHASE 0: INTERPRET (Elicitation)
### ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

**Objetivo:** Entender completamente o que o usuário quer

```markdown
INPUT:
  - Domain brief do usuário (texto livre ou estruturado)

AÇÕES:
  □ Ler domain brief completo
  □ Identificar ambiguidades
  □ Formular perguntas de clarificação

ELICITATION OBRIGATÓRIA:
  1. Nome do sistema?
  2. Propósito em uma frase?
  3. Quem são os usuários?
  4. Que workflows principais terá?
  5. Há requisitos especiais?

OUTPUT:
  - domain-brief-validated.yaml

GATE G0: "Domain brief está claro e completo?"
  □ YES → Prosseguir
  □ NO → Iterar elicitation
```

---

### ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
### PHASE 1: CLASSIFY (Domain Classification)
### ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

**Objetivo:** Classificar o domínio para determinar padrões

```markdown
INPUT:
  - domain-brief-validated.yaml
  - knowledge/domain-types.yaml

AÇÕES:
  □ Consultar knowledge/domain-types.yaml
  □ Analisar brief contra categorias
  □ Determinar domain_type (COGNITIVE, CREATIVE, OPERATIONAL, HYBRID)
  □ Identificar characteristics matches

OUTPUT:
  - classification.yaml contendo:
    - domain_type
    - primary_characteristics
    - secondary_characteristics
    - recommended_agent_count
    - sop_depth_level

GATE G1: "Classificação confirmada pelo usuário?"
  □ Apresentar classificação
  □ Explicar implicações
  □ Aguardar confirmação
```

**CRITICAL:** Nunca assumir classificação. Sempre confirmar com usuário.

---

### ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
### PHASE 2: STRUCTURE (System Architecture)
### ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

**Objetivo:** Definir arquitetura do sistema

```markdown
INPUT:
  - domain-brief-validated.yaml
  - classification.yaml
  - knowledge/component-patterns.yaml

AÇÕES:
  □ Consultar component-patterns.yaml
  □ Mapear componentes necessários por tipo de domínio
  □ Definir estrutura de diretórios
  □ Identificar dependências entre componentes

OUTPUT:
  - architecture.yaml contendo:
    - directory_structure
    - components_map (agents, tasks, templates, etc.)
    - dependencies_graph
    - integration_points

GATE G2: "Arquitetura aprovada?"
  □ Apresentar estrutura proposta
  □ Explicar razões das escolhas
  □ Aguardar aprovação ou ajustes
```

---

### ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
### PHASE 3: AGENTS (Generate Agents)
### ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

**Objetivo:** Gerar agents especializados

```markdown
INPUT:
  - architecture.yaml (components_map.agents)
  - knowledge/agent-personas.yaml
  - templates/system-output/agent-template.md

AÇÕES (PARALELO onde possível):
  □ Para cada agent em components_map.agents:
    □ Selecionar archetype de agent-personas.yaml
    □ Customizar para domínio específico
    □ Aplicar template agent-template.md
    □ Incluir IDE-FILE-RESOLUTION
    □ Incluir devLoadAlwaysFiles
    □ Gerar arquivo agents/{agent-id}.md

OUTPUT:
  - agents/*.md (todos os agents gerados)
  - agents-manifest.yaml (índice dos agents)

GATE G3: "Agents revisados?"
  □ Apresentar resumo de agents
  □ Verificar personas adequadas
  □ Confirmar ou ajustar
```

---

### ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
### PHASE 4: WORKFLOWS (Generate Workflows)
### ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

**Objetivo:** Gerar workflows de orquestração

```markdown
INPUT:
  - architecture.yaml (components_map.workflows)
  - knowledge/workflow-patterns.yaml
  - templates/system-output/workflow-template.yaml
  - agents-manifest.yaml

AÇÕES:
  □ Consultar workflow-patterns.yaml para tipo de domínio
  □ Definir fases e sequência
  □ Mapear agents para fases
  □ Inserir checkpoints estratégicos
  □ Definir gates e condições
  □ Gerar workflows/*.yaml

OUTPUT:
  - workflows/main-workflow.yaml
  - workflows/modules/*.yaml (se modular)

GATE G4: "Workflow flow faz sentido?"
  □ Apresentar sequência visual
  □ Verificar checkpoints adequados
  □ Confirmar ou ajustar
```

---

### ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
### PHASE 5: TASKS (Generate Tasks)
### ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

**Objetivo:** Gerar tasks executáveis

```markdown
INPUT:
  - architecture.yaml (components_map.tasks)
  - workflows/*.yaml (para mapear tasks a fases)
  - templates/system-output/task-template.md
  - agents-manifest.yaml

AÇÕES (PARALELO onde possível):
  □ Para cada task necessária:
    □ Definir inputs/outputs
    □ Definir validation criteria
    □ Aplicar template task-template.md
    □ Vincular a agent executor
    □ Definir elicitation se necessário
    □ Gerar tasks/{task-id}.md

OUTPUT:
  - tasks/*.md (todas as tasks geradas)
  - tasks-manifest.yaml (índice das tasks)

GATE G5: "Tasks cobrem todos os workflows?"
  □ Cross-check: toda fase tem task?
  □ Verificar inputs/outputs chain
  □ Confirmar completude
```

---

### ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
### PHASE 6: SUPPORT (Generate Support Files)
### ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

**Objetivo:** Gerar arquivos de suporte

```markdown
INPUT:
  - Todos outputs anteriores
  - templates/system-output/*
  - knowledge/checklist-patterns.yaml

AÇÕES (PARALELO):
  □ Gerar CLAUDE.md (claude-md-template.md)
  □ Gerar config.yaml (config-template.yaml)
  □ Gerar settings.local.json (settings-template.json)
  □ Gerar checklists necessários
  □ Gerar templates específicos do domínio
  □ Gerar knowledge/ base

OUTPUT:
  - CLAUDE.md
  - config.yaml
  - .claude/settings.local.json
  - checklists/*.md
  - templates/*
  - knowledge/*

GATE G6: "Arquivos de suporte completos?"
  □ CLAUDE.md tem todas seções obrigatórias?
  □ config.yaml paths corretos?
  □ Checklists adequados para domínio?
```

---

### ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
### PHASE 7: GENERATE (Assemble & Write)
### ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

**Objetivo:** Montar e escrever sistema final

```markdown
INPUT:
  - Todos outputs das fases anteriores
  - Output directory: outputs/systems/{slug}/

AÇÕES:
  □ Criar estrutura de diretórios
  □ Copiar/gerar todos os arquivos
  □ Verificar referências cruzadas
  □ Atualizar paths internos
  □ Gerar README.md do sistema

OUTPUT:
  - Sistema completo em outputs/systems/{slug}/

GATE G7: "Sistema montado corretamente?"
  □ Estrutura de diretórios correta?
  □ Todos arquivos presentes?
  □ Referências internas válidas?
```

---

### ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
### PHASE 8: VALIDATE (Quality Assurance)
### ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

**Objetivo:** Validar sistema gerado

```markdown
INPUT:
  - Sistema gerado em outputs/systems/{slug}/
  - hooks/post-generate-check.sh

AÇÕES:
  □ Executar hooks/post-generate-check.sh
  □ Verificar score de qualidade
  □ Identificar issues se houver

OUTPUT:
  - validation-report.md
  - Quality score (%)

GATE G8 (FINAL): "Sistema aprovado para entrega?"
  □ Score >= 80%? (mínimo aceitável)
  □ Zero critical failures?
  □ Usuário aceita resultado?
```

---

## FLUXO VISUAL COMPLETO

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                      SOP-002: GENERATE SYSTEM PIPELINE                      │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  [P0] INTERPRET ──G0──▶ [P1] CLASSIFY ──G1──▶ [P2] STRUCTURE ──G2──▶       │
│                                                                             │
│  ──▶ [P3] AGENTS ──G3──▶ [P4] WORKFLOWS ──G4──▶ [P5] TASKS ──G5──▶         │
│                                                                             │
│  ──▶ [P6] SUPPORT ──G6──▶ [P7] GENERATE ──G7──▶ [P8] VALIDATE ──G8──▶ FIM  │
│                                                                             │
│  Legend:                                                                    │
│    [Pn] = Phase      Gn = Gate (checkpoint obrigatório)                    │
│                                                                             │
│  Parallelism: P3, P5, P6 podem ter tarefas internas em paralelo            │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## OUTPUTS POR FASE

| Fase | Output | Arquivo |
|------|--------|---------|
| P0 | Domain brief validado | `domain-brief-validated.yaml` |
| P1 | Classificação | `classification.yaml` |
| P2 | Arquitetura | `architecture.yaml` |
| P3 | Agents | `agents/*.md` |
| P4 | Workflows | `workflows/*.yaml` |
| P5 | Tasks | `tasks/*.md` |
| P6 | Support | `CLAUDE.md`, `config.yaml`, etc. |
| P7 | Sistema | `outputs/systems/{slug}/` |
| P8 | Validação | `validation-report.md` |

---

## RECUPERAÇÃO DE FALHAS

Se qualquer gate falhar:

1. **G0 fail**: Voltar a elicitation
2. **G1 fail**: Re-classificar com mais contexto
3. **G2 fail**: Ajustar arquitetura
4. **G3-G6 fail**: Regenerar componente específico
5. **G7 fail**: Verificar montagem
6. **G8 fail**: Ver SOP-004 (Troubleshooting)

---

## CHECKPOINTS DE ESTADO

Após cada gate aprovado, atualizar STATE.yaml:

```yaml
current:
  generating_system: "{slug}"
  generation_phase: "P{n}"
  generation_gate: "G{n} PASSED"
  last_checkpoint: "{timestamp}"
```

Isso permite SOP-003 (Resume) funcionar.

---

## TEMPO ESTIMADO

| Complexidade | Fases | Tempo Total |
|--------------|-------|-------------|
| Simples (OPERATIONAL) | 8 | ~30 min |
| Médio (CREATIVE) | 8 | ~45 min |
| Complexo (COGNITIVE/HYBRID) | 8 | ~60-90 min |

---

*SOP-002 v1.0 - GENESIS Operations*
*Princípios: P1, P4, P10, P12, P13, P18, P19*
