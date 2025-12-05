# SOP-003: Resume Generation Protocol

> **Propósito**: Retomar uma geração de sistema que foi interrompida, garantindo continuidade sem perda de trabalho ou inconsistências.
>
> **Versão**: 1.0
> **Criado**: 2025-12-04
> **Princípios aplicados**: P2 (State-Externalized), P4 (Checkpoints), P8 (Fail-Fast-Recover)

---

## Quando Usar

- Sessão anterior foi interrompida durante SOP-002
- Context window excedeu limite durante geração
- Erro recuperável ocorreu em alguma fase
- Usuário pausou geração e quer continuar

---

## PRÉ-REQUISITOS

```markdown
□ SOP-001 (Session Start) completado
□ Geração anterior existe (parcialmente)
□ STATE.yaml tem registro da geração interrompida
```

---

## FASE 1: Diagnóstico (3 min)

### 1.1 Verificar STATE.yaml

```markdown
□ Ler STATE.yaml
□ Localizar seção de geração interrompida:

CAMPOS ESPERADOS:
  current.generating_system: "{slug}"
  current.generation_phase: "P{n}"
  current.generation_gate: "G{n-1} PASSED" ou "G{n} FAILED"
  current.last_checkpoint: "{timestamp}"
```

### 1.2 Identificar Ponto de Interrupção

```markdown
□ Qual foi a última fase COMPLETA?
□ Qual gate foi o último APROVADO?
□ Há outputs intermediários salvos?
```

**Output:** Diagnóstico claro do ponto de retomada

---

## FASE 2: Inventário de Outputs (5 min)

### 2.1 Verificar Outputs Existentes

```markdown
□ Navegar para outputs/systems/{slug}/ (ou diretório temporário)
□ Listar arquivos existentes:

CHECKLIST POR FASE:
  □ P0: domain-brief-validated.yaml existe?
  □ P1: classification.yaml existe?
  □ P2: architecture.yaml existe?
  □ P3: agents/*.md existem? Quantos?
  □ P4: workflows/*.yaml existem?
  □ P5: tasks/*.md existem? Quantos?
  □ P6: CLAUDE.md, config.yaml existem?
  □ P7: Estrutura montada?
  □ P8: validation-report.md existe?
```

### 2.2 Verificar Integridade

```markdown
□ Arquivos existentes estão completos? (não truncados)
□ YAML é válido? (parseable)
□ Referências cruzadas estão corretas?
```

**Output:** Inventário completo com status de cada arquivo

---

## FASE 3: Determinar Estratégia de Retomada

### 3.1 Árvore de Decisão

```
┌────────────────────────────────────────────────────────────────┐
│                   ESTRATÉGIA DE RETOMADA                       │
├────────────────────────────────────────────────────────────────┤
│                                                                │
│  Última fase completa = ?                                      │
│                                                                │
│  P0-P2 (Planejamento):                                         │
│    → Regenerar é rápido, pode recomeçar do zero se necessário │
│    → Ou continuar da próxima fase                              │
│                                                                │
│  P3-P5 (Geração de componentes):                               │
│    → NÃO regenerar o que já existe                             │
│    → Completar apenas o que falta                              │
│    → Verificar consistência com anteriores                     │
│                                                                │
│  P6-P7 (Montagem):                                             │
│    → Regenerar support files é seguro                          │
│    → Remontar estrutura se necessário                          │
│                                                                │
│  P8 (Validação):                                               │
│    → Re-executar validação completa                            │
│    → Corrigir issues identificados                             │
│                                                                │
└────────────────────────────────────────────────────────────────┘
```

### 3.2 Definir Plano de Retomada

```markdown
TEMPLATE DE PLANO:

□ Fase de retomada: P{n}
□ Gate a ser re-validado: G{n-1} (confirmar outputs anteriores)
□ Ações específicas:
  1. [ação 1]
  2. [ação 2]
  3. ...
□ Gate de saída: G{n}
□ Próxima fase após retomada: P{n+1}
```

---

## FASE 4: Validar Estado Anterior

### 4.1 Re-validar Gate Anterior

```markdown
□ Se retomando de P{n}, re-validar G{n-1}:
  □ Outputs da fase anterior estão corretos?
  □ Usuário ainda aprova decisões anteriores?
  □ Contexto mudou desde interrupção?
```

### 4.2 Checkpoint de Confirmação

```markdown
APRESENTAR AO USUÁRIO:

"Geração interrompida detectada:
- Sistema: {slug}
- Última fase completa: P{n-1}
- Outputs salvos: [lista]

Plano de retomada:
- Continuar de: P{n}
- Ações: [resumo]

Confirma retomada? [YES/NO]"

□ Aguardar confirmação
□ Se NO: Discutir alternativas
```

---

## FASE 5: Executar Retomada

### 5.1 Restaurar Contexto

```markdown
□ Carregar todos outputs anteriores relevantes:
  □ domain-brief-validated.yaml
  □ classification.yaml
  □ architecture.yaml
  □ [outros necessários para fase atual]

□ Restaurar estado mental:
  □ Que decisões foram tomadas?
  □ Que padrões foram selecionados?
  □ Que customizações foram feitas?
```

### 5.2 Continuar de SOP-002

```markdown
□ Ir para SOP-002, fase P{n}
□ Seguir procedimento normal a partir dali
□ Manter consciência de que é retomada (não duplicar trabalho)
```

---

## FLUXO VISUAL

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                      SOP-003: RESUME GENERATION                             │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  [1] DIAGNÓSTICO                                                            │
│       ↓                                                                     │
│       Ler STATE.yaml → Identificar ponto de interrupção                    │
│       ↓                                                                     │
│  [2] INVENTÁRIO                                                             │
│       ↓                                                                     │
│       Verificar outputs existentes → Verificar integridade                 │
│       ↓                                                                     │
│  [3] ESTRATÉGIA                                                             │
│       ↓                                                                     │
│       Determinar fase de retomada → Definir plano                          │
│       ↓                                                                     │
│  [4] VALIDAÇÃO                                                              │
│       ↓                                                                     │
│       Re-validar gate anterior → Confirmar com usuário                     │
│       ↓                                                                     │
│  [5] RETOMADA                                                               │
│       ↓                                                                     │
│       Restaurar contexto → Continuar SOP-002 de P{n}                       │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## CASOS ESPECIAIS

### Caso 1: Outputs Corrompidos

```markdown
SE arquivos existentes estão corrompidos:
  □ Identificar arquivos afetados
  □ Determinar se é possível regenerar apenas esses
  □ Se muitos afetados: Considerar reiniciar do zero
  □ Comunicar ao usuário antes de prosseguir
```

### Caso 2: Contexto Muito Antigo

```markdown
SE geração foi interrompida há muito tempo:
  □ Verificar se requisitos ainda são válidos
  □ Re-confirmar classification com usuário
  □ Pode ser mais eficiente reiniciar
```

### Caso 3: Gate Falhou (não interrupção)

```markdown
SE interrupção foi por falha de gate (não por tempo/contexto):
  □ Ir direto para SOP-004 (Troubleshooting)
  □ Resolver issue específico
  □ Depois retomar normalmente
```

---

## ATUALIZAÇÃO DE STATE

Ao iniciar retomada:

```yaml
current:
  generating_system: "{slug}"
  generation_phase: "P{n}"
  generation_status: "RESUMING"
  resume_timestamp: "{now}"
  resume_from_gate: "G{n-1}"
```

Ao completar retomada (sistema gerado):

```yaml
current:
  generating_system: null
  generation_phase: null
  generation_status: "COMPLETE"
  last_generated: "{slug}"
  completed_at: "{timestamp}"
```

---

## ERROS COMUNS

| Erro | Consequência | Prevenção |
|------|--------------|-----------|
| Não verificar integridade | Erros em cascata | Sempre validar outputs anteriores |
| Regenerar o que já existe | Desperdício de tempo/tokens | Inventário antes de agir |
| Ignorar mudança de contexto | Sistema desatualizado | Confirmar requisitos ainda válidos |
| Não re-validar gate anterior | Continuar de estado inválido | Re-validação obrigatória |

---

*SOP-003 v1.0 - GENESIS Operations*
*Princípios: P2, P4, P8*
