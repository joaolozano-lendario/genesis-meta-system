# G2 - Gate de Arquitetura

> **Portão de Qualidade após OP-2: Arquitetura Generativa**

---

## Checklist Obrigatório

### Fluxo e Estrutura (Valor 5: Parcimônia)

- [ ] O fluxo de fases é o caminho mais curto e eficaz para o resultado?
- [ ] Cada fase tem um objetivo claro e distinto?
- [ ] A navegação é intuitiva (Princípio de Navigability)?
- [ ] Cada passo é um verbo, uma ação?

### Decisões-Chave (Valor 1: Rigor)

- [ ] Os pontos de inflexão críticos foram identificados?
- [ ] Cada decisão tem critérios objetivos e trade-offs explícitos?
- [ ] As decisões forçam escolhas conscientes, não automáticas?

### Métricas e Artefatos (Valor 3: Impacto)

- [ ] As métricas estão diretamente ligadas ao objetivo?
- [ ] As métricas são acionáveis (não são "métricas de vaidade")?
- [ ] Os artefatos funcionam como "APIs" entre as fases?

### Coerência Lógica (Valor 1: Rigor)

- [ ] A estrutura é internamente coerente, sem contradições?
- [ ] Não há lacunas entre fases?
- [ ] Cada parte serve ao todo?

### Ergonomia Cognitiva (Valor 2: Ergonomia)

- [ ] Número de fases respeita limite 4±1?
- [ ] Número de passos por fase respeita limite 4±1?
- [ ] A carga cognitiva foi minimizada?

---

## Critérios de Avanço

**NÃO AVANCE para OP-3 até que:**

1. A planta baixa seja impecável E intuitiva
2. As decisões-chave revelem os dilemas fundamentais
3. As métricas provem que o objetivo foi alcançado

---

## Ação em Caso de Falha

Se QUALQUER item falhar:

1. Identifique qual aspecto precisa refinamento
2. Use o valor correspondente como guia
3. Retorne à task específica de OP-2
4. Reapresente para validação

---

## AskUserQuestion Template

```yaml
question: "Arquitetura com [N] fases, [M] decisões-chave, [P] métricas. Aprovar?"
options:
  - "Aprovar - Avançar para OP-3"
  - "Ajustar - Refinar arquitetura"
  - "Voltar - Refazer diagnóstico"
```

---

*Valores Dominantes: RIGOR + ERGONOMIA (estrutura elegante e funcional)*
