# GENESIS - Sistema Gerador de Sistemas Claude Code Native

> Transforme descricoes de dominio em sistemas Claude Code Native completos e funcionais.

**Versao:** 2.0.0 (State-of-Art) | **Score:** 98% | **Status:** CERTIFIED

---

## O que e GENESIS?

GENESIS e um **meta-sistema** que gera sistemas completos para Claude Code. Voce descreve o que quer (um "domain brief"), e GENESIS cria:

- `CLAUDE.md` - Configuracao principal do sistema
- Agents especializados para seu dominio
- Tasks executaveis com inputs/outputs claros
- Workflows de orquestracao
- Config e settings prontos para uso

**Em outras palavras:** GENESIS e um sistema que cria sistemas.

### Features State-of-Art (v2.0.0)

- **TodoWrite Integration** - Progresso visual durante toda geracao
- **AskUserQuestion em Gates** - Interacao nativa em checkpoints criticos
- **Task Tool Parallelism** - Fases P3-P6 executam em paralelo
- **Extended Thinking** - Raciocinio profundo em classificacao e arquitetura
- **Scoring Automatico Real** - Glob/Grep para contagem e validacao
- **Test Suite Completo** - 20 testes automatizados

---

## Quick Start (5 minutos)

```bash
# 1. Ativar skill GENESIS (opcional - comandos funcionam diretamente)
> Ative o skill genesis-core

# 2. Gerar seu sistema
/GENESIS:tasks:generate-system

# 3. Seguir o wizard interativo
# - TodoWrite mostra progresso (11 items)
# - AskUserQuestion em G0, G1, G2, G8
# - Descreva seu dominio
# - Confirme classificacao
# - Aprove estrutura
# - Receba sistema completo com score

# 4. Validar sistema existente
/GENESIS:tasks:validate-system outputs/systems/meu-sistema/
```

Ver guia completo: [QUICK-START.md](QUICK-START.md)

---

## Como Funciona

GENESIS opera em **8 fases** com **checkpoints humanos** nos momentos criticos:

```
P0: INTERPRET   → Extrair requisitos do brief
P1: CLASSIFY    → Determinar tipo de dominio (COGNITIVE/TECHNICAL/CREATIVE/OPERATIONAL)
P2: STRUCTURE   → Definir arquitetura do sistema
P3: AGENTS      → Gerar agentes especializados
P4: WORKFLOWS   → Criar fluxos de orquestracao
P5: TASKS       → Gerar tasks executaveis
P6: SUPPORT     → Criar templates, checklists, knowledge
P7: GENERATE    → Montar sistema completo
P8: VALIDATE    → Garantir qualidade
```

**Checkpoints estrategicos (Gates):**
- G0: Review do entendimento
- G1: Aprovacao da classificacao
- G2: Aprovacao da arquitetura
- G7: Aprovacao antes de gerar
- G8: Aprovacao final

---

## Tipos de Sistema Suportados

| Tipo | Descricao | Exemplo |
|------|-----------|---------|
| COGNITIVE | Processamento cognitivo | MMOS (clonagem mental) |
| TECHNICAL | Automacao tecnica | DevOps, CI/CD |
| CREATIVE | Producao criativa | Sintetica Factory |
| OPERATIONAL | Processos de negocio | CRM, ERP |
| HYBRID | Combinacao | GENESIS (COGNITIVE+TECHNICAL) |

---

## Comandos Disponiveis (11 total)

### Comandos Principais (v2.0.0 State-of-Art)

| Comando | Descricao |
|---------|-----------|
| `/GENESIS:tasks:generate-system` | Gerar sistema completo (TodoWrite + AskUserQuestion + Task tool) |
| `/GENESIS:tasks:validate-system` | Validar sistema com scoring REAL (Glob/Grep) |

### Comandos de Gerenciamento

| Comando | Descricao |
|---------|-----------|
| `/GENESIS:tasks:list-systems` | Lista sistemas gerados em outputs/systems/ |
| `/GENESIS:tasks:show-system` | Mostra detalhes de um sistema especifico |
| `/GENESIS:tasks:export-system` | Exporta sistema para diretorio externo |
| `/GENESIS:tasks:delete-system` | Remove sistema gerado (com confirmacao) |

### Comandos de Controle

| Comando | Descricao |
|---------|-----------|
| `/GENESIS:tasks:check-status` | Ver status atual da geracao |
| `/GENESIS:tasks:resume-generation` | Retomar geracao interrompida |
| `/GENESIS:tasks:abort-generation` | Abortar geracao em andamento |
| `/GENESIS:tasks:run-tests` | Executar test suite (20 testes) |

### Ativacao de Agente

| Comando | Descricao |
|---------|-----------|
| `@meta-orchestrator` | Ativar agente orquestrador |

---

## Principios Fundamentais

GENESIS segue 20 principios destilados de sistemas bem-sucedidos:

1. **Paralelismo** - Tasks independentes em paralelo
2. **Estado Externo** - Estado em arquivos YAML, nao em memoria
3. **Checkpoints Estrategicos** - Validacao humana em momentos criticos
4. **Elicitacao Obrigatoria** - Sempre clarificar antes de executar

---

## Estrutura de um Sistema Gerado

```
{sistema-gerado}/
├── CLAUDE.md           # Configuracao principal
├── config.yaml         # Parametros do sistema
├── agents/             # Agentes especializados
│   ├── orchestrator.md
│   └── {domain-agents}.md
├── tasks/              # Tasks executaveis
│   └── {phase}/
│       └── {task}.md
├── workflows/          # Fluxos de trabalho
│   └── main-workflow.yaml
├── templates/          # Templates de output
├── checklists/         # Checklists de validacao
└── knowledge/          # Base de conhecimento
```

---

## Documentacao

- [QUICK-START.md](QUICK-START.md) - Guia de 5 minutos
- [USER-GUIDE.md](USER-GUIDE.md) - Guia completo de uso
- [EXAMPLES.md](EXAMPLES.md) - Exemplos de sistemas gerados
- [TROUBLESHOOTING.md](TROUBLESHOOTING.md) - Solucao de problemas
- [FAQ.md](FAQ.md) - Perguntas frequentes
- [ARCHITECTURE.md](ARCHITECTURE.md) - Design interno
- [API-REFERENCE.md](API-REFERENCE.md) - Referencia de comandos
- [CONTRIBUTING.md](CONTRIBUTING.md) - Como contribuir
- [CHANGELOG.md](CHANGELOG.md) - Historico de mudancas

---

## Requisitos

- Claude Code CLI
- Skill `genesis-core` carregado
- Permissao para criar arquivos

---

## Status

**Versao:** 2.0.0 (State-of-Art)
**Score de Qualidade:** 98%
**Status:** CERTIFIED

### Componentes

| Componente | Total | Status |
|------------|-------|--------|
| Agents | 5 | COMPLETE |
| Tasks | 22 | COMPLETE |
| Slash Commands | 11 | COMPLETE |
| Knowledge | 12 | COMPLETE |
| Test Suite | 20 testes | COMPLETE |

---

## Licenca

MIT License - Use, modifique, distribua livremente.

---

## Links

- [STATE-OF-ART-FEATURES.md](STATE-OF-ART-FEATURES.md) - Detalhes das features v2.0.0
- [CHANGELOG.md](CHANGELOG.md) - Historico de mudancas

---

*GENESIS v2.0.0 - Criando sistemas que criam valor*
