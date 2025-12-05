# SOP-001: Session Start Protocol

> **Propósito**: Garantir que toda sessão GENESIS comece com contexto completo e consciência do estado atual do sistema.
>
> **Versão**: 1.0
> **Criado**: 2025-12-04
> **Princípios aplicados**: P2 (State-Externalized), P12 (Clarify-Before-Execute), P20 (Verify Implementation)

---

## Quando Usar

- **SEMPRE** ao iniciar uma nova sessão de trabalho no GENESIS
- Após longo período sem trabalhar no sistema
- Ao trocar entre branches ou versões

---

## FASE 1: Consciência do Sistema (2 min)

### 1.1 Ler STATE.yaml

```markdown
□ Abrir e ler: expansion-packs/meta-sistema/STATE.yaml

VERIFICAR:
  □ current.phase - Em que fase estamos?
  □ current.last_action - O que foi feito por último?
  □ current.next_action - O que deve ser feito agora?
  □ scores.overall - Qual é o progresso atual?
  □ blockers - Há bloqueios?
```

**Output esperado:** Consciência completa do estado

### 1.2 Verificar Milestone Atual

```markdown
□ Identificar milestone ativo em STATE.yaml
□ Ler epic correspondente em BACKLOG/
□ Verificar quais stories estão COMPLETE vs PENDING
```

**Output esperado:** Clareza sobre o que falta fazer

---

## FASE 2: Contexto da Sessão (3 min)

### 2.1 Definir Objetivo

```markdown
□ Qual é o objetivo específico DESTA sessão?
□ Isso está alinhado com current.next_action?
□ Se diferente, é uma mudança válida de prioridade?
```

### 2.2 Mapear Arquivos Relevantes

```markdown
□ Que arquivos serão lidos?
□ Que arquivos serão modificados?
□ Consultar file-dependency-map.yaml para dependências
```

### 2.3 Checar Never Forget

```markdown
□ Ler ops/checklists/never-forget.md
□ Verificar se objetivo viola alguma regra absoluta
```

---

## FASE 3: Preparação (2 min)

### 3.1 Criar Session Log (se aplicável)

```markdown
□ Se sessão envolve modificações significativas:
  □ Criar log em ops/logs/YYYY-MM-DD-slug.md
  □ Usar template: ops/logs/TEMPLATE-session-log.md
```

### 3.2 Sincronizar Estado Mental

```markdown
□ Tenho clareza sobre:
  □ O que fazer
  □ Por que fazer
  □ Como fazer (qual SOP seguir)
  □ Como validar (qual checklist usar)
```

---

## FASE 4: Gate de Início

### Checklist Final Antes de Começar

```markdown
□ STATE.yaml lido e compreendido
□ Epic/Story atual identificada
□ Objetivo da sessão definido
□ Never Forget revisado
□ Session Log criado (se necessário)
```

**GATE: Só prossiga se TODOS os items acima estiverem checked.**

---

## Fluxo Visual

```
┌─────────────────────────────────────────────────────────────┐
│                    SOP-001: SESSION START                   │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  [1] LER STATE.yaml                                         │
│       ↓                                                     │
│  [2] VERIFICAR milestone/epic                               │
│       ↓                                                     │
│  [3] DEFINIR objetivo da sessão                             │
│       ↓                                                     │
│  [4] MAPEAR arquivos e dependências                         │
│       ↓                                                     │
│  [5] CHECAR never-forget                                    │
│       ↓                                                     │
│  [6] CRIAR session log (se necessário)                      │
│       ↓                                                     │
│  [7] GATE: Todos checks passed?                             │
│       │                                                     │
│       ├── YES → Prosseguir com trabalho                    │
│       └── NO → Resolver pendências primeiro                │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## Outputs Esperados

| Fase | Output |
|------|--------|
| 1 | Consciência do estado atual |
| 2 | Objetivo claro para a sessão |
| 3 | Session log criado (se aplicável) |
| 4 | Autorização para prosseguir |

---

## Erros Comuns a Evitar

| Erro | Consequência | Prevenção |
|------|--------------|-----------|
| Começar sem ler STATE | Trabalho duplicado | Sempre ler primeiro |
| Ignorar next_action | Perda de sequência | Respeitar ou justificar mudança |
| Não criar session log | Perda de contexto | Log obrigatório para modificações |
| Pular never-forget | Violação de regras | Sempre revisar |

---

## Conexão com Outros SOPs

```
SOP-001 (Este)
    ↓
SOP-002 (Se objetivo = gerar sistema)
    ou
SOP-003 (Se objetivo = retomar geração)
    ou
Trabalho específico (Se objetivo = desenvolvimento GENESIS)
```

---

## Exemplo de Início de Sessão

```markdown
# Session Start: 2025-12-04

## STATE.yaml Summary
- Phase: IMPLEMENTATION
- Milestone: M1 - Core Foundation
- Last action: Story 1.3 Hooks - COMPLETE
- Next action: Story 1.4 SOPs Operacionais
- Score: 62%

## Objetivo desta sessão
Implementar Story 1.4 - SOPs Operacionais completos

## Arquivos a modificar
- expansion-packs/meta-sistema/ops/*
- expansion-packs/meta-sistema/STATE.yaml
- expansion-packs/meta-sistema/BACKLOG/epic-01-core-foundation.md

## Never Forget reviewed
✓ Checked - nenhuma violação

## Gate Status
✓ ALL CHECKS PASSED - Prosseguindo
```

---

*SOP-001 v1.0 - GENESIS Operations*
*Princípios: P2, P12, P20*
