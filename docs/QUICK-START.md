# GENESIS Quick Start

> Gere seu primeiro sistema Claude Code Native em 5 minutos.

**Versao:** 2.0.0 (State-of-Art)

---

## Pre-requisitos

1. Claude Code CLI instalado
2. Acesso ao repositorio com GENESIS

---

## Passo 1: Iniciar Geracao

Use diretamente (skill ativa automaticamente):

```bash
/GENESIS:tasks:generate-system
```

**O que acontece:**
- TodoWrite cria 11 items de tracking (fases + gates)
- Voce ve progresso visual durante toda execucao

---

## Passo 2: Descreva seu Dominio

Quando solicitado, forneca um **domain brief**:

```yaml
name: "Meu Sistema de Tarefas"
description: "Sistema para gerenciar tarefas de equipe"
core_transformation: "De tarefas desorganizadas para fluxo produtivo"
target_users: "Equipes de 5-20 pessoas"
key_capabilities:
  - Criar e atribuir tarefas
  - Acompanhar progresso
  - Gerar relatorios
```

**Dicas para um bom brief:**
- Seja especifico sobre o problema que resolve
- Descreva a transformacao (de X para Y)
- Liste 3-5 capacidades principais
- Mencione quem vai usar

---

## Passo 3: Confirme a Classificacao (Gate G1)

GENESIS usa **AskUserQuestion** para confirmar:

```
╔═══════════════════════════════════════════════════════╗
║ GATE G1: Classification Confirmation                  ║
╠═══════════════════════════════════════════════════════╣
║ Classificacao sugerida: OPERATIONAL                   ║
║                                                       ║
║ Motivo: Sistema focado em processos de negocio        ║
║ com fluxos definidos e automacao de tarefas.          ║
║                                                       ║
║ Opcoes:                                               ║
║ [1] GO - Aprovar classificacao                        ║
║ [2] Ajustar para TECHNICAL                            ║
║ [3] Ajustar para CREATIVE                             ║
║ [4] Ajustar para COGNITIVE                            ║
╚═══════════════════════════════════════════════════════╝
```

**Este checkpoint usa AskUserQuestion nativo** - voce clica na opcao desejada.

---

## Passo 4: Aprove a Estrutura (Gate G2)

GENESIS usa **Extended Thinking** para arquitetura, depois apresenta via **AskUserQuestion**:

```
╔═══════════════════════════════════════════════════════╗
║ GATE G2: Architecture Approval                        ║
╠═══════════════════════════════════════════════════════╣
║ Estrutura proposta:                                   ║
║ - 3 agents: orchestrator, task-manager, reporter      ║
║ - 5 phases: intake, assign, execute, track, report    ║
║ - 8 tasks distribuidas nas phases                     ║
║                                                       ║
║ Opcoes:                                               ║
║ [1] GO - Aprovar arquitetura                          ║
║ [2] Ajustar - Mais agents                             ║
║ [3] Ajustar - Menos phases                            ║
║ [4] NO-GO - Repensar abordagem                        ║
╚═══════════════════════════════════════════════════════╝
```

---

## Passo 5: Geracao Paralela (P3-P6)

Apos aprovacao, GENESIS usa **Task tool** para gerar em paralelo:

```
[TodoWrite: Fase P3 - in_progress]

Executando em paralelo (Task tool):
├── Agent 1: orchestrator.md .......... [gerando]
├── Agent 2: task-manager.md .......... [gerando]
└── Agent 3: reporter.md .............. [gerando]

[TodoWrite: Fase P3 - completed]
[TodoWrite: Fase P4 - in_progress]
...
```

## Passo 6: Receba seu Sistema (Gate G8)

Sistema gerado com **scoring automatico via Glob/Grep**:

```
Sistema gerado em: outputs/systems/meu-sistema-tarefas/

Arquivos criados (Glob count: 15):
✓ CLAUDE.md
✓ config.yaml
✓ agents/orchestrator.md
✓ agents/task-manager.md
✓ agents/reporter.md
✓ tasks/01-intake/create-task.md
✓ tasks/02-assign/assign-task.md
✓ ...
✓ workflows/main-workflow.yaml

=== Validation Scores (Glob/Grep) ===
Completeness: 98% (15/15 arquivos)
Consistency: 100% (12/12 referencias validas)
Principles: 95% (19/20 checks)
Overall: 97%

Status: CERTIFIED
```

---

## Proximos Passos

1. **Revisar** - Leia o CLAUDE.md gerado
2. **Validar** - Execute `/GENESIS:tasks:validate-system outputs/systems/meu-sistema/`
3. **Customizar** - Ajuste agents e tasks conforme necessario
4. **Testar** - Execute o workflow principal
5. **Iterar** - Refine baseado no uso real

### Comandos Uteis

```bash
# Listar sistemas gerados
/GENESIS:tasks:list-systems

# Ver detalhes de um sistema
/GENESIS:tasks:show-system outputs/systems/meu-sistema/

# Exportar para outro local
/GENESIS:tasks:export-system outputs/systems/meu-sistema/ /destino/
```

---

## Exemplo Completo

```bash
# 1. Iniciar geracao
/GENESIS:tasks:generate-system

# 2. Fornecer brief quando solicitado
name: "Content Pipeline"
description: "Sistema para produzir conteudo em escala"
domain_type_hint: "CREATIVE"
core_transformation: "De ideias soltas para conteudo publicado"
key_capabilities:
  - Brainstorm de ideias
  - Criacao de drafts
  - Revisao e edicao
  - Publicacao multi-canal

# 3. Confirmar classificacao: CREATIVE
# 4. Aprovar estrutura proposta
# 5. Receber sistema completo
```

---

## Dicas

- **Seja especifico** - Quanto mais detalhado o brief, melhor o sistema
- **Nao pule checkpoints** - Eles existem para garantir qualidade
- **Itere** - Primeiro sistema funcional, depois otimize
- **Use exemplos** - Veja sistemas gerados em `demos/`

---

## Features State-of-Art Utilizadas

| Feature | Onde | Beneficio |
|---------|------|-----------|
| TodoWrite | Todo o fluxo | Progresso visual |
| AskUserQuestion | G0, G1, G2, G8 | Interacao nativa |
| Task tool | P3-P6 | Geracao paralela |
| Extended Thinking | P1, P2 | Decisoes melhores |
| Glob/Grep | P8 | Scoring real |

---

## Problemas?

- Ver [TROUBLESHOOTING.md](TROUBLESHOOTING.md)
- Ver [FAQ.md](FAQ.md)
- Ver [STATE-OF-ART-FEATURES.md](STATE-OF-ART-FEATURES.md)

---

*GENESIS v2.0.0 - Tempo estimado: 5-10 minutos para primeiro sistema*
