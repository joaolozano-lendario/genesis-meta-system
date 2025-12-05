# GENESIS API Reference

> Referencia completa de comandos, agents, e interfaces do GENESIS.

---

## Slash Commands

### /GENESIS:tasks:generate-system

Inicia a geracao de um novo sistema Claude Code Native.

**Uso:**
```
/GENESIS:tasks:generate-system
```

**Parametros:** Nenhum (brief solicitado interativamente)

**Fluxo:**
1. Solicita domain brief
2. Executa pipeline P0-P8
3. Solicita aprovacao em checkpoints
4. Gera sistema em `outputs/`

**Output:**
- Sistema completo em `outputs/{nome-sistema}/`
- Log de geracao
- Relatorio de validacao

**Exemplo:**
```
> /GENESIS:tasks:generate-system

GENESIS: Por favor, forneca o domain brief para o sistema.

> name: "Task Manager"
> description: "Sistema de gestao de tarefas"
> core_transformation: "De tarefas desorganizadas para fluxo produtivo"
> key_capabilities:
>   - Criar tarefas
>   - Acompanhar progresso

GENESIS: Iniciando geracao...
[Pipeline executa com checkpoints]
```

---

### /GENESIS:tasks:validate-system

Valida um sistema existente ou recem-gerado.

**Uso:**
```
/GENESIS:tasks:validate-system
```

**Parametros:** Caminho para sistema (solicitado se nao obvio)

**Metricas Validadas:**
- Completeness (>= 95%)
- Consistency (= 100%)
- Principles (>= 90%)

**Output:**
```yaml
validation_report:
  system: "nome-sistema"
  scores:
    completeness: 98
    consistency: 100
    principles: 92
    overall: 96
  status: "PASS"
  issues: []
  warnings: 2
```

---

### /GENESIS:tasks:resume-generation

Retoma uma geracao interrompida.

**Uso:**
```
/GENESIS:tasks:resume-generation
```

**Comportamento:**
1. Busca `genesis-state.yaml` do ultimo sistema
2. Identifica ultimo checkpoint aprovado
3. Retoma do proximo passo

**Pre-requisitos:**
- Geracao anterior interrompida
- `genesis-state.yaml` existente

---

### /GENESIS:tasks:check-status

Mostra status atual de GENESIS ou geracao em andamento.

**Uso:**
```
/GENESIS:tasks:check-status
```

**Output:**
```
=== GENESIS Status ===

System: GENESIS v0.5.0
Score: 91% (target: 89%)

Current Generation: None
Last Generation: task-manager (completed)

Components:
- Agents: 5/5 COMPLETE
- Tasks: 22/22 COMPLETE
- Templates: 6/6 COMPLETE
```

---

### /GENESIS:tasks:abort-generation

Aborta uma geracao em andamento.

**Uso:**
```
/GENESIS:tasks:abort-generation
```

**Comportamento:**
1. Marca geracao como abortada
2. Preserva arquivos gerados ate o momento
3. Cria abort marker com detalhes

**Output:**
- Arquivo `genesis-abort.yaml` com razao
- Arquivos parciais preservados

---

## Agents

### @meta-orchestrator

Orquestrador principal que coordena o pipeline.

**Ativacao:**
```
@meta-orchestrator
```

**Responsabilidades:**
- Interpretar intent do usuario
- Rotear para agent apropriado
- Gerenciar estado entre fases
- Enforcar checkpoints
- Consolidar outputs

**Comandos:**
- `start` - Iniciar nova geracao
- `status` - Ver status
- `resume` - Retomar
- `abort` - Abortar

---

### @domain-analyst

Especialista em analise e classificacao de dominios.

**Fases:** P0 (Interpret), P1 (Classify)

**Capacidades:**
- Extrair requisitos de briefs
- Classificar tipo de dominio
- Identificar transformacao core
- Mapear capacidades

**Inputs:**
- Domain brief (YAML ou texto)

**Outputs:**
- Requisitos estruturados
- Classificacao com justificativa

---

### @system-architect

Especialista em design de arquitetura de sistemas.

**Fases:** P2 (Structure), P3 (Agents), P4 (Workflows)

**Capacidades:**
- Projetar estrutura de sistema
- Definir fases e componentes
- Especificar agents
- Desenhar workflows

**Inputs:**
- Requisitos estruturados
- Classificacao de dominio

**Outputs:**
- Blueprint do sistema
- Definicoes de agents
- Especificacoes de workflows

---

### @component-generator

Especialista em geracao de componentes.

**Fases:** P5 (Tasks), P6 (Support), P7 (Generate)

**Capacidades:**
- Gerar tasks com inputs/outputs
- Criar templates
- Criar checklists
- Criar knowledge base
- Escrever arquivos finais

**Inputs:**
- Blueprint do sistema
- Definicoes de agents/workflows

**Outputs:**
- Arquivos de tasks
- Templates
- Checklists
- Knowledge files
- CLAUDE.md, config.yaml, etc.

---

### @system-validator

Especialista em validacao de qualidade.

**Fases:** P8 (Validate)

**Capacidades:**
- Validar completude
- Verificar consistencia
- Checar aderencia a principios
- Gerar relatorios

**Inputs:**
- Sistema gerado completo

**Outputs:**
- Relatorio de validacao
- Scores por metrica
- Lista de issues/warnings

---

## Interfaces

### Domain Brief

Formato de entrada para geracao:

```yaml
# Campos obrigatorios
name: string              # Nome do sistema
description: string       # Descricao em 1-2 frases
core_transformation: string  # "De X para Y"
key_capabilities:         # Lista de capacidades
  - string
  - string
  - string

# Campos opcionais
target_users: string      # Quem usa o sistema
domain_context: string    # Contexto adicional
domain_type_hint: string  # COGNITIVE|TECHNICAL|CREATIVE|OPERATIONAL|HYBRID
constraints:              # Restricoes
  - string
integrations:             # Sistemas externos
  - string
```

### Validation Report

Formato de output de validacao:

```yaml
validation_report:
  system: string          # Nome do sistema
  version: string         # Versao
  validated_at: datetime  # Timestamp

  scores:
    completeness: number  # 0-100
    consistency: number   # 0-100
    principles: number    # 0-100
    overall: number       # 0-100

  thresholds:
    completeness: 95
    consistency: 100
    principles: 90
    overall: 89

  status: string          # PASS|FAIL|WARNING

  issues:                 # Problemas criticos
    - id: string
      severity: "critical"
      message: string
      file: string

  warnings:               # Avisos nao criticos
    - id: string
      severity: "warning"
      message: string
      file: string
```

### Generation State

Formato de estado de geracao:

```yaml
generation:
  id: string              # ID unico da geracao
  status: string          # IN_PROGRESS|COMPLETED|ABORTED
  started_at: datetime
  completed_at: datetime
  current_phase: string   # P0-P8

inputs:
  domain_brief: object    # Brief original

checkpoints:
  G0: {status: string, response: string, timestamp: datetime}
  G1: {status: string, response: string, timestamp: datetime}
  # ...

outputs:
  phase_0:
    completed: boolean
    files: [string]
    data: object
  # ...

errors: []
warnings: []
```

---

## Configuracao

### config.yaml

```yaml
genesis:
  version: "0.5.0"

paths:
  output_base: "outputs/"
  templates: "templates/system-output/"
  knowledge: "knowledge/"

generation:
  parallel_tasks: true
  checkpoint_timeout_minutes: 30
  backup_on_checkpoint: true

validation:
  thresholds:
    completeness: 95
    consistency: 100
    principles: 90
    overall: 89

  fail_on_warning: false
```

### settings.local.json

```json
{
  "permissions": {
    "allow": [
      "Skill(genesis-core)",
      "Bash(mkdir:*)",
      "Bash(dir:*)"
    ]
  }
}
```

---

## Knowledge Files

### domain-types.yaml

```yaml
types:
  COGNITIVE:
    description: "Processamento de conhecimento"
    indicators: [...]
    typical_agents: [...]

  TECHNICAL:
    description: "Automacao tecnica"
    indicators: [...]
    typical_agents: [...]

  CREATIVE:
    description: "Producao criativa"
    indicators: [...]
    typical_agents: [...]

  OPERATIONAL:
    description: "Processos de negocio"
    indicators: [...]
    typical_agents: [...]

  HYBRID:
    description: "Combinacao de tipos"
    combinations: [...]
```

### elicitation-patterns.yaml

```yaml
patterns:
  G0_REVIEW:
    type: "REVIEW"
    template: |
      Entendi o seguinte do seu brief:
      {summary}

      Isso esta correto?
    options:
      - "Correto, prosseguir"
      - "Ajustar: {feedback}"

  G1_GO_NO_GO:
    type: "GO_NO_GO"
    template: |
      Classificacao: {classification}
      Justificativa: {justification}

      Aprovar classificacao?
    options:
      - "GO - Aprovar"
      - "NO-GO - Ajustar"
```

---

## Codigos de Erro

| Codigo | Descricao | Acao |
|--------|-----------|------|
| E001 | Brief invalido | Verificar formato YAML |
| E002 | Tipo nao reconhecido | Usar tipo valido |
| E003 | Checkpoint timeout | Retomar geracao |
| E004 | Arquivo nao criado | Verificar permissoes |
| E005 | Referencia quebrada | Corrigir referencia |
| E006 | YAML invalido | Validar sintaxe |
| E007 | State corrompido | Restaurar backup |
| E008 | Validacao falhou | Ver relatorio |

---

*GENESIS API Reference v0.5.0*
