---
task-id: check-status
name: Verificar Status do Pipeline ATHENAS
agent: athenas-orchestrator
version: 1.0.0
purpose: Mostrar status atual do forge pipeline e frameworks em progresso

workflow-mode: informational
elicit: false

outputs:
  - type: status_report
    description: "Status de frameworks em geração, última operação, próximos passos"

user-confirmation-required: false
---

# Verificar Status ATHENAS

## Purpose

Mostra o estado atual do sistema ATHENAS:
- Frameworks em geração (se houver)
- Última operação executada
- Progresso em pipeline ativo
- Próximos passos sugeridos

---

## Check Status

### 1. Verificar Pipeline Ativo

```yaml
active_pipeline:
  status: "[ACTIVE|IDLE]"

  se_ativo:
    framework_nome: "[Nome do framework em geração]"
    framework_slug: "[slug]"

    pipeline_stage:
      operacao_atual: "[OP-1|OP-2|OP-3|OP-4]"
      gate_atual: "[G1|G2|G3|G4|None]"
      status: "[in_progress|waiting_user|completed]"

    progresso:
      operacoes_completas: "[N/4]"
      gates_aprovados: "[N/4]"
      percentual: "[(Ops_completas / 4) * 100]%"

    proxima_acao:
      tipo: "[user_input|system_processing|gate_approval]"
      descricao: "[O que precisa acontecer para prosseguir]"

  se_idle:
    ultima_atividade:
      framework: "[Último framework trabalhado]"
      operacao: "[Última operação]"
      timestamp: "[Quando]"
      resultado: "[Completo|Abortado|Em espera]"
```

---

### 2. Verificar Frameworks Gerados

**Usar Glob** para encontrar frameworks:

```bash
# Procurar por frameworks completos
ls outputs/frameworks/*/manifest.yaml
```

```yaml
frameworks_existentes:
  total: "[N frameworks]"

  lista:
    - slug: "[framework-1-slug]"
      nome: "[Nome]"
      data_criacao: "[Data]"
      score_qualidade: "[X%]"
      status: "[COMPLETE|INCOMPLETE]"

    - slug: "[framework-2-slug]"
      nome: "[Nome]"
      data_criacao: "[Data]"
      score_qualidade: "[X%]"
      status: "[COMPLETE|INCOMPLETE]"
```

---

### 3. Verificar Diagnósticos Salvos

```bash
# Procurar por diagnósticos
ls outputs/diagnostics/*/diagnostico-*.md
```

```yaml
diagnosticos_existentes:
  total: "[N diagnósticos]"

  lista:
    - produto: "[Nome produto]"
      arquetipo: "[Arquétipo identificado]"
      data: "[Data diagnóstico]"
      status: "[Framework gerado|Só diagnóstico]"
```

---

### 4. System Health

```yaml
system_health:
  knowledge_base:
    archetypos: "[EXISTS|MISSING]"
    fisicas_narrativas: "[EXISTS|MISSING]"
    rubrica_validacao: "[EXISTS|MISSING]"
    templates: "[EXISTS|MISSING]"

  status: "[HEALTHY|DEGRADED|ERROR]"

  warnings:
    - "[Warning 1 se houver]"
    - "[Warning 2 se houver]"
```

---

## Status Report Display

```markdown
# ATHENAS STATUS REPORT

---

## Pipeline Status

**Estado:** [ACTIVE|IDLE]

### [Se ACTIVE]

**Framework em Geração:** [Nome]

**Progresso:**
- ✅ OP-1: Decodificação - COMPLETO
- ✅ G1: Validação Reenquadramento - APROVADO
- 🔄 OP-2: Físicas Narrativas - EM PROGRESSO
- ⏸ G2: Validação Físicas - AGUARDANDO
- ⏸ OP-3: Jornada - PENDENTE
- ⏸ G3: Validação Jornada - PENDENTE
- ⏸ OP-4: Sistematização - PENDENTE
- ⏸ G4: Aprovação Final - PENDENTE

**Percentual Completo:** [X%]

**Próxima Ação:**
[Descrição do que precisa acontecer]

---

### [Se IDLE]

**Última Atividade:**
- Framework: [Nome]
- Operação: [Operação]
- Data: [Timestamp]
- Resultado: [Status]

**Sistema:** Pronto para nova geração

---

## Frameworks Gerados

| Framework | Data | Score | Status |
|-----------|------|-------|--------|
| [Nome 1] | [Data] | [X%] | ✅ COMPLETO |
| [Nome 2] | [Data] | [Y%] | ⚠️ INCOMPLETO |

**Total:** [N frameworks]

---

## Diagnósticos Salvos

| Produto | Arquétipo | Data | Ação |
|---------|-----------|------|------|
| [Produto 1] | [Arquétipo] | [Data] | Framework gerado |
| [Produto 2] | [Arquétipo] | [Data] | Só diagnóstico |

**Total:** [N diagnósticos]

---

## System Health

**Status:** [✅ HEALTHY | ⚠️ DEGRADED | ❌ ERROR]

**Knowledge Base:**
- Arquétipos: [✅|❌]
- Físicas Narrativas: [✅|❌]
- Rubrica Validação: [✅|❌]
- Templates: [✅|❌]

**Warnings:**
[Lista de warnings se houver, ou "Nenhum warning"]

---

## Ações Disponíveis

### Se tem pipeline ativo:
```
# Continuar pipeline ativo
[Sistema retoma automaticamente onde parou]
```

### Se sistema idle:
```
# Criar novo framework
/ATHENAS:tasks:forge-framework

# Diagnóstico rápido
/ATHENAS:tasks:diagnose-brief

# Auditar framework existente
/ATHENAS:tasks:audit-framework

# Ver arquétipos
/ATHENAS:tasks:list-archetypes
```

---

**Status gerado em:** [ISO timestamp]
**ATHENAS v1.0.0**
```

---

## Optional: Detailed View

Se usuário pedir mais detalhes de um framework específico:

```yaml
framework_detail:
  metadata:
    nome: "[Nome]"
    slug: "[slug]"
    arquetipo: "[Arquétipo]"
    versao: "1.0.0"

  scores:
    rubrica_total: "[X/45]"
    percentual: "[Y%]"
    rating: "[MASTERPIECE|EXCELLENT|GOOD|etc]"

  stress_tests:
    pitch: "[PASS|FAIL]"
    diferenciacao: "[PASS|FAIL]"
    aplicacao_imediata: "[PASS|FAIL]"
    escala_audiencia: "[PASS|FAIL]"
    total_passed: "[N/4]"

  arquivos:
    - framework-completo.pdf
    - apresentacao.pdf
    - guia-implementacao.md
    - checklist-validacao.md

  localizacao: "outputs/frameworks/[slug]/"

  proximas_acoes:
    - "[Ação sugerida 1]"
    - "[Ação sugerida 2]"
```

---

## Error States

### Pipeline Corrompido

Se encontrar estado inconsistente:

```yaml
error_state:
  tipo: "CORRUPTED_PIPELINE"
  detalhes: "[Descrição do problema]"

  recovery_options:
    - acao: "Retomar do último checkpoint válido"
      comando: "[Como retomar]"

    - acao: "Abortar pipeline e começar novo"
      comando: "/ATHENAS:tasks:forge-framework"

    - acao: "Exportar trabalho parcial"
      comando: "[Como exportar]"
```

### Knowledge Base Faltando

```yaml
error_state:
  tipo: "MISSING_KNOWLEDGE"
  arquivos_faltando:
    - "[Arquivo 1]"
    - "[Arquivo 2]"

  impacto: "[O que não funcionará sem esses arquivos]"

  recovery:
    - acao: "Verificar instalação ATHENAS"
    - acao: "Restaurar knowledge base padrão"
```

---

## Quick Reference

```
/ATHENAS:tasks:check-status

Mostra:
- Pipeline ativo (se houver)
- Frameworks gerados
- Diagnósticos salvos
- System health
- Próximas ações disponíveis
```

**Use quando:**
- Retomar trabalho após pausa
- Verificar o que foi feito
- Diagnosticar problemas
- Decidir próxima ação

---

**ATHENAS v1.0.0** | Status Check Task
**Output:** Current system state and available actions
**No side effects:** Read-only, não modifica estado
