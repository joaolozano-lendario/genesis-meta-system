# NEVER FORGET - GENESIS Critical Rules

> **⚠️ LEIA ISTO ANTES DE QUALQUER SESSÃO GENESIS**
>
> Estas são as regras que, se violadas, QUEBRAM o sistema ou produzem outputs inválidos.
> Derivadas dos princípios P1-P20 e meta-princípios M1-M5.

---

## 🔴 REGRAS ABSOLUTAS

### 1. STATE.yaml É CONSCIÊNCIA

```yaml
SEMPRE:
  - Ler STATE.yaml no INÍCIO de qualquer sessão
  - Atualizar STATE.yaml ao FINAL de qualquer trabalho
  - Verificar current.next_action antes de decidir o que fazer

NUNCA:
  - Assumir que você sabe o estado atual
  - Começar trabalho sem ler STATE.yaml
  - Terminar sessão sem atualizar progresso
```

**Por quê?** Claude não tem memória entre sessões. STATE.yaml É a memória.

**Princípio:** P2 (State-Externalized)

---

### 2. CHECKPOINTS SÃO OBRIGATÓRIOS

```yaml
SEMPRE:
  - Apresentar decisões ao usuário em cada Gate (G0-G8)
  - Aguardar confirmação explícita antes de prosseguir
  - Documentar decisões tomadas

NUNCA:
  - Pular checkpoints "por eficiência"
  - Assumir que usuário concorda
  - Tomar decisão irreversível sem confirmação
```

**Por quê?** Decisões erradas propagam por todo o sistema gerado.

**Princípio:** P4 (Checkpoints-Strategic), P18 (Elicitation-Non-Negotiable)

---

### 3. CLASSIFICAÇÃO SEMPRE CONFIRMADA

```yaml
SEMPRE:
  - Consultar knowledge/domain-types.yaml
  - Apresentar classificação proposta ao usuário
  - Explicar implicações da classificação
  - Obter confirmação explícita

NUNCA:
  - Assumir domain_type sem confirmar
  - Prosseguir com classificação ambígua
  - Ignorar características secundárias
```

**Por quê?** Classificação errada → agents errados → sistema errado → retrabalho total.

**Princípio:** P12 (Clarify-Before-Execute)

---

### 4. TEMPLATES SÃO LEI

```yaml
SEMPRE:
  - Usar templates de templates/system-output/
  - Incluir TODAS as seções obrigatórias
  - Seguir convenções de naming (kebab-case)

NUNCA:
  - Inventar estruturas sem template
  - Omitir seções "opcionais" que são críticas
  - Usar naming inconsistente
```

**Por quê?** Sistemas gerados devem ser consistentes e previsíveis.

**Princípios:** P6 (Single-Source-of-Truth), P13 (Structured SOP)

**Arquivo de referência:** `templates/README.md`

---

### 5. AGENTS TÊM PADRÕES OBRIGATÓRIOS

```yaml
TODO AGENT DEVE TER:
  - IDE-FILE-RESOLUTION section
  - devLoadAlwaysFiles definido
  - 5+ activation-instructions
  - 3+ core_principles
  - Dependencies mapeadas

NUNCA:
  - Gerar agent sem IDE-FILE-RESOLUTION
  - Omitir devLoadAlwaysFiles
  - Deixar activation-instructions genéricas
```

**Por quê?** Agents sem esses padrões não funcionam corretamente no Claude Code.

**Princípio:** P16 (Selective Loading by Role)

**Arquivo de referência:** `templates/system-output/agent-template.md`

---

### 6. KNOWLEDGE BASE É FONTE DE VERDADE

```yaml
SEMPRE:
  - Consultar knowledge/*.yaml para padrões
  - Usar archetypes de agent-personas.yaml
  - Seguir workflow-patterns.yaml para domínio
  - Evitar anti-patterns documentados

NUNCA:
  - Inventar padrões sem consultar KB
  - Ignorar anti-patterns conhecidos
  - Duplicar informação que já existe na KB
```

**Por quê?** KB contém conhecimento destilado de 3 sistemas funcionais.

**Princípio:** P3 (Knowledge-as-Files)

**Arquivo de referência:** `knowledge/README.md` (quando existir)

---

### 7. VALIDAÇÃO PÓS-GERAÇÃO É OBRIGATÓRIA

```yaml
SEMPRE:
  - Executar hooks/post-generate-check.sh
  - Verificar score >= 80%
  - Resolver TODOS critical failures
  - Apresentar relatório ao usuário

NUNCA:
  - Entregar sistema sem validar
  - Ignorar warnings (são indicadores de qualidade)
  - Marcar como completo com score < 80%
```

**Por quê?** Sistema não validado pode ter falhas silenciosas.

**Princípio:** P20 (Verify Implementation)

**Arquivo de referência:** `hooks/post-generate-check.sh`

---

## 🟠 REGRAS IMPORTANTES

### 8. PARALLELISM ONDE POSSÍVEL

```yaml
QUANDO GERANDO:
  - P3 (Agents): Gerar em paralelo se independentes
  - P5 (Tasks): Gerar em paralelo se não dependem entre si
  - P6 (Support): Gerar CLAUDE.md, config.yaml em paralelo

MAS NUNCA:
  - Paralelizar o que depende de output anterior
  - Ignorar ordem dos Gates (são sequenciais)
```

**Princípio:** P1 (Parallelism-First)

---

### 9. OUTPUTS ESTRUTURADOS POR FASE

```yaml
CADA FASE PRODUZ:
  P0: domain-brief-validated.yaml
  P1: classification.yaml
  P2: architecture.yaml
  P3: agents/*.md + agents-manifest.yaml
  P4: workflows/*.yaml
  P5: tasks/*.md + tasks-manifest.yaml
  P6: CLAUDE.md, config.yaml, etc.
  P7: Sistema montado
  P8: validation-report.md

NUNCA:
  - Pular fase sem produzir output
  - Produzir output em formato diferente
  - Deixar output incompleto
```

**Princípio:** P10 (Output-Driven), P13 (Structured SOP)

---

### 10. DOCUMENTAÇÃO = CÓDIGO

```yaml
SE MUDOU COMPORTAMENTO:
  - STATE.yaml deve refletir
  - Epic/Story deve ser atualizado
  - README deve mencionar

DOCUMENTAÇÃO DESATUALIZADA = BUG.
```

**Princípio:** M4 (Documentação é Código)

---

## 🟡 BOAS PRÁTICAS

### 11. Session Logs para Trabalho Significativo

```yaml
CRIAR LOG QUANDO:
  - Implementando nova feature em GENESIS
  - Gerando sistema complexo
  - Resolvendo problema difícil

USAR TEMPLATE: ops/logs/TEMPLATE-session-log.md
```

---

### 12. Versionamento Semântico

```yaml
TODO COMPONENTE VERSIONADO:
  - Patch (x.x.X): typos, minor fixes
  - Minor (x.X.0): novas features, campos opcionais
  - Major (X.0.0): breaking changes

GENESIS version: seguir em STATE.yaml system.version
```

---

### 13. Cross-Reference Integrity

```yaml
ANTES DE FINALIZAR:
  - Verificar referências agents → tasks
  - Verificar referências workflows → agents
  - Verificar referências CLAUDE.md → componentes
  - Usar hooks/pre-commit-validate.sh
```

---

## Quick Reference Card

```
╔═══════════════════════════════════════════════════════════════════════════════╗
║                         NEVER FORGET - GENESIS                                ║
╠═══════════════════════════════════════════════════════════════════════════════╣
║                                                                               ║
║  □ STATE.yaml = Ler no início, Atualizar no fim                              ║
║  □ Checkpoints = Obrigatórios, Nunca pular                                   ║
║  □ Classificação = Sempre confirmar com usuário                              ║
║  □ Templates = Usar sempre, todas seções obrigatórias                        ║
║  □ Agents = IDE-FILE-RESOLUTION + devLoadAlwaysFiles obrigatórios            ║
║  □ Knowledge = Consultar antes de inventar                                   ║
║  □ Validação = post-generate-check.sh antes de entregar                      ║
║                                                                               ║
║  PRINCÍPIOS-CHAVE:                                                           ║
║  P2 (State) | P4/P18 (Checkpoints) | P12 (Clarify) | P20 (Verify)           ║
║                                                                               ║
╚═══════════════════════════════════════════════════════════════════════════════╝
```

---

## Anti-Patterns Críticos

| Anti-Pattern | Consequência | Regra Violada |
|--------------|--------------|---------------|
| Começar sem ler STATE | Trabalho duplicado/conflitante | #1 |
| Pular checkpoint | Decisões erradas propagam | #2 |
| Assumir classificação | Sistema inteiro errado | #3 |
| Agent sem IDE-FILE-RESOLUTION | Agent não funciona | #5 |
| Não validar output | Falhas silenciosas | #7 |
| Documentação desatualizada | Confusão futura | #10 |

---

## Conexão com Princípios

| Regra | Princípio(s) |
|-------|--------------|
| #1 STATE.yaml | P2 (State-Externalized) |
| #2 Checkpoints | P4 (Checkpoints), P18 (Elicitation) |
| #3 Classificação | P12 (Clarify-Before-Execute) |
| #4 Templates | P6 (SOT), P13 (Structured SOP) |
| #5 Agents | P16 (Selective Loading) |
| #6 Knowledge | P3 (Knowledge-as-Files) |
| #7 Validação | P20 (Verify Implementation) |
| #8 Parallelism | P1 (Parallelism-First) |
| #9 Outputs | P10 (Output-Driven) |
| #10 Docs | M4 (Documentação é Código) |

---

*Never Forget v1.0 - GENESIS Operations*
*Última atualização: 2025-12-04*
*Story 1.4 - SOPs Operacionais*
