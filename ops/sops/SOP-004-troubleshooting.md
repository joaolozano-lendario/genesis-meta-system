# SOP-004: Troubleshooting Protocol

> **Propósito**: Guia para diagnosticar e resolver problemas comuns durante geração de sistemas ou desenvolvimento do GENESIS.
>
> **Versão**: 1.0
> **Criado**: 2025-12-04
> **Princípios aplicados**: P8 (Fail-Fast-Recover), P20 (Verify Implementation), M4 (Documentação é Código)

---

## Quando Usar

- Gate falhou durante SOP-002
- Validação pós-geração reportou falhas
- Sistema gerado não funciona como esperado
- Erro inesperado durante qualquer operação

---

## SEÇÃO 1: Diagnóstico Rápido

### 1.1 Árvore de Decisão Inicial

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                        DIAGNÓSTICO RÁPIDO                                   │
├─────────────────────────────────────────────────────────────────────────────┤
│                                                                             │
│  O problema é durante GERAÇÃO ou no SISTEMA GERADO?                        │
│                                                                             │
│  DURANTE GERAÇÃO:                                                           │
│    → Ver Seção 2: Problemas de Pipeline                                    │
│                                                                             │
│  NO SISTEMA GERADO:                                                         │
│    → Ver Seção 3: Problemas de Output                                      │
│                                                                             │
│  NO PRÓPRIO GENESIS:                                                        │
│    → Ver Seção 4: Problemas Internos                                       │
│                                                                             │
└─────────────────────────────────────────────────────────────────────────────┘
```

---

## SEÇÃO 2: Problemas de Pipeline

### 2.1 Gate G0 Falhou (Elicitation)

**Sintomas:**
- Domain brief incompleto
- Respostas ambíguas do usuário
- Requisitos contraditórios

**Diagnóstico:**
```markdown
□ Domain brief foi lido completamente?
□ Perguntas de clarificação foram feitas?
□ Respostas do usuário foram registradas?
```

**Soluções:**
| Causa | Solução |
|-------|---------|
| Brief muito vago | Fazer perguntas específicas: nome, propósito, usuários, workflows |
| Usuário não sabe o que quer | Mostrar exemplos de sistemas similares (knowledge/examples/) |
| Requisitos contraditórios | Listar contradições, pedir resolução explícita |

---

### 2.2 Gate G1 Falhou (Classification)

**Sintomas:**
- Classificação incorreta
- Usuário não concorda com domain_type
- Características não batem

**Diagnóstico:**
```markdown
□ domain-types.yaml foi consultado?
□ Características foram listadas para usuário?
□ Classificação foi explicada?
```

**Soluções:**
| Causa | Solução |
|-------|---------|
| Domínio híbrido não reconhecido | Verificar se é HYBRID explicitamente |
| Classificação ambígua | Apresentar 2-3 opções, deixar usuário escolher |
| Novo tipo de domínio | Documentar para adicionar a domain-types.yaml |

---

### 2.3 Gates G3-G5 Falharam (Geração de Componentes)

**Sintomas:**
- Agents/Tasks/Workflows incompletos
- Templates não aplicados corretamente
- Referências quebradas

**Diagnóstico:**
```markdown
□ Templates corretos foram usados?
□ Campos obrigatórios foram preenchidos?
□ Referências entre componentes estão consistentes?
```

**Soluções:**
| Causa | Solução |
|-------|---------|
| Template desatualizado | Verificar version do template vs atual |
| Campo obrigatório faltando | Consultar knowledge/component-patterns.yaml |
| Referência circular | Mapear dependências, quebrar ciclo |
| Agent sem IDE-FILE-RESOLUTION | Adicionar seção (obrigatória) |

---

### 2.4 Gate G8 Falhou (Validação)

**Sintomas:**
- post-generate-check.sh reportou falhas
- Score abaixo de 80%
- Critical failures

**Diagnóstico:**
```markdown
□ Executar hooks/post-generate-check.sh novamente
□ Ler validation-report.md detalhadamente
□ Identificar categoria das falhas
```

**Soluções por Categoria:**

| Categoria | Falhas Comuns | Solução |
|-----------|---------------|---------|
| Core Structure | CLAUDE.md faltando | Regenerar com template |
| CLAUDE.md Quality | Seções faltando | Adicionar seções obrigatórias |
| Agent Validation | IDE-FILE-RESOLUTION | Adicionar pattern a todos agents |
| Task Validation | inputs/outputs undefined | Definir explicitamente |
| Workflow Validation | Gates faltando | Inserir checkpoints |
| Cross-Reference | Referência quebrada | Corrigir ou remover referência |

---

## SEÇÃO 3: Problemas de Output

### 3.1 Sistema Gerado Não Funciona

**Sintomas:**
- Slash commands não aparecem
- Agents não ativam
- Tasks não executam

**Diagnóstico:**
```markdown
□ Sistema foi colocado no local correto?
□ .claude/commands/ foi gerado?
□ CLAUDE.md está no root?
□ settings.local.json tem permissões corretas?
```

**Soluções:**
| Causa | Solução |
|-------|---------|
| Local errado | Mover para expansion-packs/ ou projeto |
| Sync não executado | Rodar install-hooks.sh, fazer commit |
| Permissões negadas | Verificar settings.local.json allow/deny |
| CLAUDE.md não carregado | Verificar path está correto |

---

### 3.2 Qualidade Baixa do Sistema

**Sintomas:**
- Agents genéricos demais
- Workflows não fazem sentido para o domínio
- Checklists inadequados

**Diagnóstico:**
```markdown
□ Classification estava correta?
□ Customização foi aplicada?
□ Knowledge base foi consultada?
```

**Soluções:**
| Causa | Solução |
|-------|---------|
| Classification errada | Voltar a P1, reclassificar |
| Sem customização | Adicionar customization aos agents |
| KB não consultada | Verificar referências a knowledge/*.yaml |

---

## SEÇÃO 4: Problemas Internos do GENESIS

### 4.1 STATE.yaml Corrompido

**Sintomas:**
- YAML inválido
- Campos faltando
- Estado inconsistente

**Solução:**
```markdown
□ Verificar sintaxe YAML (tabs vs spaces)
□ Comparar com STATE.yaml de backup ou template
□ Restaurar campos obrigatórios:
  - system:
  - current:
  - components:
  - scores:
```

---

### 4.2 Knowledge Base Inconsistente

**Sintomas:**
- Referências a padrões inexistentes
- Archetypes não encontrados
- Templates desatualizados

**Solução:**
```markdown
□ Verificar knowledge/*.yaml estão presentes
□ Validar sintaxe de cada arquivo
□ Cross-check referências entre arquivos
□ Se necessário, regenerar de outputs/meta-sistema/
```

---

### 4.3 Hooks Não Funcionam

**Sintomas:**
- Validação não roda
- Commits passam sem check
- Scripts dão erro

**Solução:**
```markdown
□ Hooks estão instalados?
  ls -la .git/hooks/pre-commit*

□ Se não:
  ./expansion-packs/meta-sistema/hooks/install-hooks.sh

□ Hooks são executáveis?
  chmod +x expansion-packs/meta-sistema/hooks/*.sh

□ Testar manualmente:
  ./expansion-packs/meta-sistema/hooks/pre-commit-validate.sh
```

---

## SEÇÃO 5: Erros de Princípios

### 5.1 Violação de P18 (Elicitation Pulada)

**Sintoma:** Sistema gerado sem confirmação de gates

**Consequência:** Decisões incorretas propagadas

**Correção:**
```markdown
□ Identificar qual gate foi pulado
□ Voltar àquela fase
□ Apresentar decisão ao usuário
□ Obter confirmação explícita
□ Só então prosseguir
```

---

### 5.2 Violação de P2 (Estado Não Persistido)

**Sintoma:** Progresso perdido entre sessões

**Consequência:** Retrabalho, inconsistências

**Correção:**
```markdown
□ Sempre atualizar STATE.yaml ao final de trabalho
□ Usar checkpoints intermediários para fases longas
□ Se perdido: usar SOP-003 para reconstruir estado
```

---

### 5.3 Violação de P6 (Fonte de Verdade Duplicada)

**Sintoma:** Informação conflitante em múltiplos arquivos

**Consequência:** Confusão, outputs incorretos

**Correção:**
```markdown
□ Identificar qual é a SOT (Single Source of Truth)
□ Remover duplicatas
□ Criar referências ao invés de cópias
□ Documentar em file-dependency-map.yaml
```

---

## SEÇÃO 6: Escalação

### 6.1 Quando Escalar

```markdown
ESCALAR SE:
□ Problema não está neste guia
□ Solução tentada 2x sem sucesso
□ Impacta estrutura fundamental do GENESIS
□ Requer mudança em princípios (P1-P20)
```

### 6.2 Como Escalar

```markdown
□ Documentar problema em ops/logs/
□ Incluir:
  - Sintoma exato
  - Passos para reproduzir
  - Soluções tentadas
  - Logs/outputs relevantes
□ Criar issue em BACKLOG/ se for melhoria necessária
□ Se urgente: pausar geração, comunicar bloqueio
```

---

## SEÇÃO 7: Post-Mortem

### 7.1 Template de Post-Mortem

Após resolver problema significativo, documentar:

```markdown
# Post-Mortem: [Título do Problema]

## Data
YYYY-MM-DD

## Impacto
[O que foi afetado]

## Causa Raiz
[Por que aconteceu]

## Solução Aplicada
[O que foi feito]

## Prevenção Futura
[Como evitar que aconteça novamente]

## Arquivos Modificados
- [lista]

## Lições Aprendidas
- [insights]
```

### 7.2 Onde Documentar

- **Problemas de GENESIS**: `outputs/meta-sistema/post-mortems/`
- **Problemas de Sistemas Gerados**: Dentro do sistema em `ops/post-mortems/`

---

## Quick Reference Card

```
╔══════════════════════════════════════════════════════════════════════╗
║                    TROUBLESHOOTING QUICK REF                         ║
╠══════════════════════════════════════════════════════════════════════╣
║                                                                      ║
║  Gate falhou?        → Seção 2: Problemas de Pipeline               ║
║  Sistema não roda?   → Seção 3.1: Verificar local e permissões      ║
║  Qualidade baixa?    → Seção 3.2: Reclassificar ou customizar       ║
║  STATE corrompido?   → Seção 4.1: Restaurar de template             ║
║  Hooks não rodam?    → Seção 4.3: Reinstalar e dar chmod +x         ║
║  Princípio violado?  → Seção 5: Corrigir conforme princípio         ║
║  Nada funciona?      → Seção 6: Escalar e documentar                ║
║                                                                      ║
╚══════════════════════════════════════════════════════════════════════╝
```

---

*SOP-004 v1.0 - GENESIS Operations*
*Princípios: P8, P20, M4*
