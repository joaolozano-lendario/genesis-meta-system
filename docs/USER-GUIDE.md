# GENESIS User Guide

> Guia completo para usar GENESIS e gerar sistemas Claude Code Native.

**Versao:** 2.0.0 (State-of-Art)

---

## Indice

1. [Conceitos Fundamentais](#conceitos-fundamentais)
2. [Domain Brief](#domain-brief)
3. [Pipeline de Geracao](#pipeline-de-geracao)
4. [Checkpoints e Gates](#checkpoints-e-gates)
5. [Tipos de Sistema](#tipos-de-sistema)
6. [Features State-of-Art](#features-state-of-art)
7. [Customizacao](#customizacao)
8. [Validacao](#validacao)
9. [Melhores Praticas](#melhores-praticas)

---

## Conceitos Fundamentais

### O que e um Sistema Claude Code Native?

Um sistema Claude Code Native e uma colecao de arquivos que configuram o Claude Code para um dominio especifico:

- **CLAUDE.md** - Instrucoes principais para o Claude
- **Agents** - Personas especializadas
- **Tasks** - Operacoes executaveis
- **Workflows** - Orquestracao de tasks
- **Knowledge** - Base de conhecimento do dominio

### O que GENESIS faz?

GENESIS transforma uma descricao de alto nivel (domain brief) em um sistema completo e funcional. Ele:

1. Interpreta seu dominio
2. Classifica o tipo de sistema
3. Arquiteta a estrutura
4. Gera todos os componentes
5. Valida a qualidade

---

## Domain Brief

O **domain brief** e a entrada principal do GENESIS. Quanto melhor o brief, melhor o sistema gerado.

### Estrutura de um Brief

```yaml
# Identificacao
name: "Nome do Sistema"
description: "Descricao em 1-2 frases"

# Transformacao Core
core_transformation: "De [estado atual] para [estado desejado]"

# Contexto
target_users: "Quem vai usar"
domain_context: "Contexto do dominio"

# Capacidades
key_capabilities:
  - "Capacidade 1"
  - "Capacidade 2"
  - "Capacidade 3"

# Opcional: Sugestao de tipo
domain_type_hint: "COGNITIVE|TECHNICAL|CREATIVE|OPERATIONAL|HYBRID"

# Opcional: Restricoes
constraints:
  - "Restricao 1"
  - "Restricao 2"

# Opcional: Integracao
integrations:
  - "Sistema externo 1"
  - "API 2"
```

### Exemplos de Briefs

**Sistema COGNITIVE:**
```yaml
name: "Mental Model Mapper"
description: "Sistema para mapear e replicar modelos mentais"
core_transformation: "De expertise tacita para conhecimento explicito"
target_users: "Consultores e coaches"
key_capabilities:
  - Extrair padroes de pensamento
  - Mapear frameworks mentais
  - Gerar prompts personalizados
domain_type_hint: "COGNITIVE"
```

**Sistema OPERATIONAL:**
```yaml
name: "Customer Success Hub"
description: "Central de sucesso do cliente"
core_transformation: "De suporte reativo para sucesso proativo"
target_users: "Times de CS"
key_capabilities:
  - Monitorar health score
  - Automatizar touchpoints
  - Gerar playbooks
```

---

## Pipeline de Geracao

GENESIS opera em 8 fases sequenciais:

### P0: INTERPRET
- **Objetivo:** Extrair requisitos do brief
- **Output:** Requisitos estruturados
- **Gate G0:** Review do entendimento

### P1: CLASSIFY
- **Objetivo:** Determinar tipo de dominio
- **Output:** Classificacao com justificativa
- **Gate G1:** GO/NO-GO na classificacao

### P2: STRUCTURE
- **Objetivo:** Definir arquitetura
- **Output:** Blueprint do sistema
- **Gate G2:** GO/NO-GO na arquitetura

### P3: AGENTS
- **Objetivo:** Gerar agentes especializados
- **Output:** Arquivos de agents
- **Gate G3:** Review de agents

### P4: WORKFLOWS
- **Objetivo:** Criar fluxos de orquestracao
- **Output:** Arquivos de workflows
- *Sem gate - flui para proxima fase*

### P5: TASKS
- **Objetivo:** Gerar tasks executaveis
- **Output:** Arquivos de tasks
- *Sem gate - flui para proxima fase*

### P6: SUPPORT
- **Objetivo:** Criar suporte (templates, knowledge)
- **Output:** Arquivos de suporte
- **Gate G6:** Review de suporte

### P7: GENERATE
- **Objetivo:** Montar sistema completo
- **Output:** Todos arquivos gerados
- **Gate G7:** GO/NO-GO antes de finalizar

### P8: VALIDATE
- **Objetivo:** Garantir qualidade
- **Output:** Relatorio de validacao
- **Gate G8:** Aprovacao final

---

## Checkpoints e Gates

Gates sao momentos de validacao humana. Eles garantem que voce esta no caminho certo antes de prosseguir.

### Tipos de Gate

| Gate | Tipo | Quando | Acao |
|------|------|--------|------|
| G0 | REVIEW | Apos interpretacao | Confirmar entendimento |
| G1 | GO/NO-GO | Apos classificacao | Aprovar tipo |
| G2 | GO/NO-GO | Apos arquitetura | Aprovar estrutura |
| G3 | REVIEW | Apos agents | Revisar agents |
| G6 | REVIEW | Apos suporte | Revisar suporte |
| G7 | GO/NO-GO | Antes de gerar | Ultima chance de ajuste |
| G8 | APPROVAL | Apos validacao | Aceitar sistema |

### Como Responder

**Em gates REVIEW:**
- `Aprovado` - Prosseguir
- `Ajustar: [feedback]` - Fazer mudancas

**Em gates GO/NO-GO:**
- `GO` - Prosseguir para proxima fase
- `NO-GO: [razao]` - Parar e ajustar

**Em gate APPROVAL:**
- `Aceito` - Finalizar com sucesso
- `Rejeito: [razao]` - Refazer partes

---

## Tipos de Sistema

### COGNITIVE
Sistemas que processam conhecimento e pensamento.

**Caracteristicas:**
- Analise profunda
- Extracao de padroes
- Modelagem mental
- Outputs personalizados

**Exemplos:** MMOS, InnerLens, sistemas de coaching

### TECHNICAL
Sistemas que automatizam processos tecnicos.

**Caracteristicas:**
- Automacao de tarefas
- Integracao de sistemas
- DevOps e CI/CD
- Monitoramento

**Exemplos:** Deploy pipelines, data ETL, monitoring

### CREATIVE
Sistemas que produzem conteudo criativo.

**Caracteristicas:**
- Geracao de conteudo
- Design systems
- Producao em escala
- Multi-formato

**Exemplos:** Sintetica Factory, content pipelines

### OPERATIONAL
Sistemas que gerenciam processos de negocio.

**Caracteristicas:**
- Fluxos definidos
- Automacao de processos
- Rastreamento de estado
- Relatorios

**Exemplos:** CRM, ERP, project management

### HYBRID
Combinacao de dois ou mais tipos.

**Quando usar:**
- Dominio complexo com multiplas facetas
- Necessidade de capacidades diversas
- Sistemas enterprise

**Exemplo:** GENESIS (COGNITIVE + TECHNICAL)

---

## Features State-of-Art

GENESIS v2.0.0 usa todas as capacidades nativas do Claude Code:

### TodoWrite Integration

Durante toda a geracao, voce ve progresso visual:

```
[in_progress] P0: Interpretar domain brief
[pending] G0: Review do entendimento
[pending] P1: Classificar dominio
[pending] G1: Aprovar classificacao
...
```

**Beneficio:** Visibilidade total do processo.

### AskUserQuestion em Gates

Checkpoints criticos usam AskUserQuestion nativo:

```
╔═══════════════════════════════════════════════════════╗
║ GATE G1: Classification Confirmation                  ║
╠═══════════════════════════════════════════════════════╣
║ Classificacao: OPERATIONAL                            ║
║                                                       ║
║ [1] GO - Aprovar                                      ║
║ [2] Ajustar para TECHNICAL                            ║
║ [3] Ajustar para CREATIVE                             ║
║ [4] Ajustar para COGNITIVE                            ║
╚═══════════════════════════════════════════════════════╝
```

**Beneficio:** Interacao nativa, clique para responder.

### Task Tool para Paralelismo

Fases P3-P6 executam em paralelo usando Task tool:

```python
# GENESIS executa automaticamente:
parallel_tasks = [
    Task("Gerar agent: orchestrator"),
    Task("Gerar agent: domain-expert"),
    Task("Gerar agent: validator"),
]
# Execucao simultanea, nao sequencial
```

**Beneficio:** Geracao 3-4x mais rapida.

### Extended Thinking

Em decisoes criticas (P1 classificacao, P2 arquitetura), Claude considera multiplos fatores:

- Caracteristicas do dominio
- Padroes de sistemas similares
- Trade-offs de cada abordagem
- Escalabilidade futura

**Beneficio:** Decisoes mais robustas.

### Scoring Automatico Real

Validacao usa Glob e Grep para contagem real:

```bash
# GENESIS executa internamente:
Glob("**/*.md") → conta arquivos
Grep("@agent-name") → verifica referencias

# Formula aplicada:
COMPLETENESS = (arquivos_encontrados / esperados) * 100
CONSISTENCY = (referencias_validas / total) * 100
```

**Beneficio:** Scores precisos, nao estimativas.

---

## Customizacao

### Apos Geracao

Voce pode customizar qualquer parte do sistema gerado:

1. **CLAUDE.md** - Ajustar instrucoes principais
2. **Agents** - Refinar personas e capacidades
3. **Tasks** - Modificar inputs/outputs
4. **Workflows** - Ajustar sequencia de execucao

### Durante Geracao

Use os checkpoints para influenciar a geracao:

- No G1, sugira tipo diferente
- No G2, peca mais/menos agents
- No G3, refine capacidades de agents
- No G7, faca ajustes finais

---

## Validacao

GENESIS valida automaticamente cada sistema gerado.

### Metricas de Qualidade

| Metrica | Descricao | Threshold |
|---------|-----------|-----------|
| Completeness | Todos componentes presentes | >= 95% |
| Consistency | Referencias validas | = 100% |
| Principles | Aderencia a principios | >= 90% |

### Relatorio de Validacao

Ao final, voce recebe:

```
=== GENESIS Validation Report ===

System: Meu Sistema
Version: 1.0.0

Scores:
- Completeness: 98% [PASS]
- Consistency: 100% [PASS]
- Principles: 92% [PASS]
- Overall: 96% [PASS]

Issues Found: 0
Warnings: 2

Status: CERTIFIED
```

---

## Melhores Praticas

### Ao Criar Brief

1. **Seja especifico** - Evite descricoes vagas
2. **Foque na transformacao** - O que muda de A para B?
3. **Liste capacidades concretas** - Acoes, nao desejos
4. **Conheca seu usuario** - Quem vai usar?

### Durante Geracao

1. **Nao pule checkpoints** - Eles previnem retrabalho
2. **De feedback claro** - "Ajustar X para Y"
3. **Itere rapido** - Primeiro funcional, depois perfeito

### Apos Geracao

1. **Leia o CLAUDE.md** - Entenda o que foi gerado
2. **Teste o workflow** - Execute o fluxo principal
3. **Documente customizacoes** - Para manutencao futura
4. **Use /validate** - Revalidar apos mudancas

---

## Comandos de Referencia (11 total)

```bash
# Geracao (v2.0.0 State-of-Art)
/GENESIS:tasks:generate-system     # Novo sistema (TodoWrite + AskUserQuestion + Task tool)
/GENESIS:tasks:resume-generation   # Retomar de checkpoint

# Validacao (v2.0.0 Scoring Real)
/GENESIS:tasks:validate-system     # Validar com Glob/Grep

# Gerenciamento
/GENESIS:tasks:list-systems        # Listar sistemas gerados
/GENESIS:tasks:show-system         # Detalhes de um sistema
/GENESIS:tasks:export-system       # Exportar para outro local
/GENESIS:tasks:delete-system       # Remover sistema

# Controle
/GENESIS:tasks:check-status        # Ver status atual
/GENESIS:tasks:abort-generation    # Abortar geracao
/GENESIS:tasks:run-tests           # Executar test suite (20 testes)

# Agente
@meta-orchestrator                  # Ativar orquestrador
```

---

## Proximos Passos

- Ver [EXAMPLES.md](EXAMPLES.md) para sistemas de exemplo
- Ver [STATE-OF-ART-FEATURES.md](STATE-OF-ART-FEATURES.md) para detalhes das features v2.0.0
- Ver [API-REFERENCE.md](API-REFERENCE.md) para detalhes de comandos
- Ver [TROUBLESHOOTING.md](TROUBLESHOOTING.md) se encontrar problemas

---

*GENESIS User Guide v2.0.0*
