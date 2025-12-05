# GENESIS Principles

> Os 20 principios fundamentais que guiam o design e operacao do GENESIS.

---

## Overview

GENESIS foi construido sobre 20 principios destilados de sistemas bem-sucedidos (AIOS, MMOS, Sintetica). Estes principios guiam todas as decisoes de design.

---

## Principios Core (P1-P5)

### P1: Paralelismo-First

**Principio:** Tasks independentes DEVEM executar em paralelo.

**Aplicacao em GENESIS:**
```yaml
# Phase 6 executa 3 tasks em paralelo:
parallel_tasks:
  - create-templates
  - create-checklists
  - create-knowledge
```

**Por que:** Reduz tempo total de geracao e maximiza eficiencia.

---

### P2: Estado-Externo

**Principio:** Todo estado DEVE ser persistido externamente, nunca apenas em memoria.

**Aplicacao em GENESIS:**
- `STATE.yaml` - Estado do sistema GENESIS
- `genesis-state.yaml` - Estado de cada geracao
- Backups em cada checkpoint

**Por que:** Permite resume, auditoria, e debug.

---

### P3: Componentes-Atômicos

**Principio:** Cada componente DEVE ter responsabilidade unica e clara.

**Aplicacao em GENESIS:**
- Tasks: Uma tarefa = um arquivo
- Agents: Um papel = um agent
- Workflows: Um fluxo = um workflow

**Por que:** Facilita manutencao, teste, e reuso.

---

### P4: Checkpoints-Estratégicos

**Principio:** Validacao humana DEVE ocorrer em decisoes criticas.

**Aplicacao em GENESIS:**
```
G0: Review do entendimento
G1: Aprovacao da classificacao
G2: Aprovacao da arquitetura
G7: Ultima chance antes de gerar
G8: Aprovacao final
```

**Por que:** Previne retrabalho e garante alinhamento.

---

### P5: Hierarquia-Clara

**Principio:** Componentes DEVEM ter hierarquia explicita.

**Aplicacao em GENESIS:**
```
meta-orchestrator
  └── domain-analyst (P0-P1)
  └── system-architect (P2-P4)
  └── component-generator (P5-P7)
  └── system-validator (P8)
```

**Por que:** Clareza de responsabilidade e comunicacao.

---

## Principios de Qualidade (P6-P10)

### P6: Validação-Contínua

**Principio:** Qualidade DEVE ser validada em cada fase, nao apenas no final.

**Aplicacao em GENESIS:**
- Validacao de YAML apos cada geracao
- Checks de consistencia por fase
- Validacao final em P8

---

### P7: Thresholds-Explícitos

**Principio:** Criterios de qualidade DEVEM ser quantificaveis.

**Aplicacao em GENESIS:**
```yaml
thresholds:
  completeness: 95%   # Minimo
  consistency: 100%   # Obrigatorio
  principles: 90%     # Minimo
  overall: 89%        # Target
```

---

### P8: Fail-Fast

**Principio:** Erros DEVEM ser detectados o mais cedo possivel.

**Aplicacao em GENESIS:**
- Validacao de brief em P0
- Classificacao validada em G1
- Arquitetura validada em G2

---

### P9: Recovery-Built-In

**Principio:** Sistema DEVE suportar recuperacao de falhas.

**Aplicacao em GENESIS:**
- Backups em cada checkpoint
- Resume de qualquer ponto
- Estado persistente

---

### P10: Auditoria-Completa

**Principio:** Todas acoes DEVEM ser rastreáveis.

**Aplicacao em GENESIS:**
- Log de geracao
- Timestamps em checkpoints
- Historico de decisoes

---

## Principios de Elicitacao (P11-P15)

### P11: Clarify-Before-Execute

**Principio:** SEMPRE clarificar antes de executar acoes significativas.

**Aplicacao em GENESIS:**
- Brief validado antes de classificar
- Classificacao confirmada antes de arquitetar
- Arquitetura aprovada antes de gerar

---

### P12: Elicitação-Não-Negociável

**Principio:** Checkpoints NUNCA sao pulados por "eficiencia".

**Aplicacao em GENESIS:**
- Gates sao obrigatorios
- Nao ha "fast path" que pule validacao
- Usuario sempre tem controle

---

### P13: Opcões-Claras

**Principio:** Quando perguntar, apresentar opcoes claras.

**Aplicacao em GENESIS:**
```
Classificacao sugerida: COGNITIVE

Opcoes:
1. [GO] Aprovar classificacao
2. [NO-GO] Mudar para outro tipo
3. [EXPLAIN] Explicar tipos disponiveis
```

---

### P14: Contexto-Suficiente

**Principio:** Usuario DEVE ter contexto para decidir.

**Aplicacao em GENESIS:**
- Justificativa para cada classificacao
- Pros/cons de arquitetura
- Implicacoes de decisoes

---

### P15: Feedback-Imediato

**Principio:** Usuario DEVE saber o que esta acontecendo.

**Aplicacao em GENESIS:**
- Status apos cada fase
- Progress indicators
- Confirmacao de acoes

---

## Principios de Design (P16-P20)

### P16: Consistência-Interna

**Principio:** Sistema gerado DEVE ser internamente consistente.

**Aplicacao em GENESIS:**
- Referencias validas entre componentes
- Nomenclatura consistente
- Estrutura previsivel

---

### P17: Extensibilidade

**Principio:** Sistema DEVE ser extensivel sem modificar core.

**Aplicacao em GENESIS:**
- Novos tipos via knowledge
- Novos agents via arquivo
- Novas tasks via diretorio

---

### P18: Documentação-Como-Código

**Principio:** Documentacao DEVE ser parte do sistema, nao externa.

**Aplicacao em GENESIS:**
- CLAUDE.md gerado automaticamente
- README em cada diretorio
- Comments em arquivos YAML

---

### P19: Minimalismo

**Principio:** Nao criar mais componentes que necessario.

**Aplicacao em GENESIS:**
- Sistema simples = menos agents
- Apenas componentes requeridos
- Evitar over-engineering

---

### P20: Usabilidade

**Principio:** Sistema DEVE ser facil de usar pelo usuario final.

**Aplicacao em GENESIS:**
- Comandos intuitivos
- Checkpoints claros
- Documentacao acessivel

---

## Anti-Patterns

O que **NAO** fazer:

| Anti-Pattern | Principio Violado | Consequencia |
|--------------|-------------------|--------------|
| Pular checkpoint | P12 | Sistema mal-alinhado |
| Estado em memoria | P2 | Impossivel resumir |
| Validacao so no final | P6 | Retrabalho massivo |
| Tasks acopladas | P3 | Manutencao dificil |
| Sem opcoes claras | P13 | Usuario confuso |
| Over-engineering | P19 | Complexidade desnecessaria |

---

## Checklist de Principios

Use este checklist ao contribuir para GENESIS:

```markdown
## Checklist P1-P20

### Core
- [ ] P1: Tasks independentes em paralelo?
- [ ] P2: Estado em arquivo YAML?
- [ ] P3: Componente tem responsabilidade unica?
- [ ] P4: Checkpoint em decisao critica?
- [ ] P5: Hierarquia clara?

### Qualidade
- [ ] P6: Validacao em cada fase?
- [ ] P7: Thresholds explicitos?
- [ ] P8: Erros detectados cedo?
- [ ] P9: Recuperacao possivel?
- [ ] P10: Acoes rastreaveis?

### Elicitacao
- [ ] P11: Clarifica antes de executar?
- [ ] P12: Checkpoints obrigatorios?
- [ ] P13: Opcoes claras?
- [ ] P14: Contexto suficiente?
- [ ] P15: Feedback imediato?

### Design
- [ ] P16: Consistencia interna?
- [ ] P17: Extensivel?
- [ ] P18: Documentacao integrada?
- [ ] P19: Minimo necessario?
- [ ] P20: Facil de usar?
```

---

## Referencia Completa

Ver arquivo completo:
```
expansion-packs/meta-sistema/knowledge/principles-reference.md
```

---

*GENESIS Principles v0.5.0*
