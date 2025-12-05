# G3 - Gate de Forjamento

> **Portão de Qualidade após OP-3: Forjamento Antifrágil**

---

## Checklist Obrigatório

### Testes de Estresse

- [ ] Teste de Ambiguidade executado (stakeholder vago)?
- [ ] Teste de Colapso de Restrição executado (recursos -50%)?
- [ ] Teste de Consequência Invertida executado (sucesso → problema)?
- [ ] Teste de Dilúvio de Dados executado (excesso de informação)?
- [ ] Framework sobreviveu a pelo menos 2 cenários adversariais?

### Análise de Impacto Sistêmico

- [ ] Consequências de 2ª ordem foram identificadas?
- [ ] Efeitos em equipes/processos adjacentes foram considerados?
- [ ] Pré-mortem foi executado?

### Adaptações (Valor 4: Adaptabilidade)

- [ ] Adaptação para tempo curto existe?
- [ ] Adaptação para poucos dados existe?
- [ ] Adaptação para alta incerteza existe?
- [ ] As "juntas flexíveis" foram projetadas?

### Riscos e Mitigações

- [ ] Risco operacional identificado com mitigação?
- [ ] Risco de adoção/cultural identificado com mitigação?
- [ ] Risco sistêmico/não-intencional identificado com mitigação?
- [ ] Cada mitigação é concreta e acionável?

---

## Critérios de Avanço

**NÃO AVANCE para OP-4 até que:**

1. O framework tenha sido temperado no fogo (2+ cenários)
2. A seção de Adaptações transforme rigidez em flexibilidade
3. Os riscos tenham mitigações práticas, não teóricas

---

## Ação em Caso de Falha

Se QUALQUER item falhar:

1. Identifique qual teste/análise está incompleto
2. Execute o cenário adversarial faltante
3. Projete adaptações e mitigações
4. O framework deve ficar MAIS ROBUSTO, não mais complicado

---

## AskUserQuestion Template

```yaml
question: "Framework passou [N]/4 stress tests. Adaptações: [LISTA]. Riscos: [N] com mitigação. Aprovar?"
options:
  - "Aprovar - Avançar para OP-4"
  - "Mais testes - Aplicar cenários adicionais"
  - "Voltar - Refazer arquitetura"
```

---

*Valores Dominantes: RIGOR + ADAPTABILIDADE (antifrágil no mundo real)*
