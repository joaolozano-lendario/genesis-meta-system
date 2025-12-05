# G1 - Gate de Diagnóstico

> **Portão de Qualidade após OP-1: Decodificação Estrutural**

---

## Checklist Obrigatório

### Reenquadramento do Problema

- [ ] O problema foi reenquadrado de forma que revela uma nova perspectiva?
- [ ] O "Trabalho a Ser Feito" (JTBD) foi identificado além do pedido explícito?
- [ ] O reenquadramento é mais poderoso que a formulação original?

### Seleção de Arquétipo

- [ ] O arquétipo escolhido espelha a "física" do problema?
- [ ] A justificativa da escolha é inquestionável?
- [ ] Composição com outros arquétipos foi considerada se necessário?

### Definição de Escopo

- [ ] A tabela Dentro/Fora foi preenchida com exclusões brutais?
- [ ] O escopo não deixa espaço para interpretações erradas?
- [ ] A força do framework está no que ele orgulhosamente ignora?

### Pré-requisitos

- [ ] Os pré-requisitos (dados, papéis, mentalidade) foram declarados?
- [ ] As condições de sucesso estão claras?
- [ ] O usuário sabe o que precisa ter antes de começar?

---

## Critérios de Avanço

**NÃO AVANCE para OP-2 até que:**

1. O problema e sua ligação com estratégia possam ser articulados em UMA frase poderosa
2. O arquétipo selecionado seja a escolha óbvia para a física do problema
3. O escopo seja tão claro que não gera dúvidas

---

## Ação em Caso de Falha

Se QUALQUER item falhar:

1. Identifique qual elemento está fraco
2. Retorne à task específica de OP-1
3. Refine até passar o checklist
4. Reapresente para validação

---

## AskUserQuestion Template

```yaml
question: "Diagnóstico: [RESUMO]. JTBD: [JTBD]. Arquétipo: [ARQUÉTIPO]. Aprovar?"
options:
  - "Aprovar - Avançar para OP-2"
  - "Ajustar - Refinar diagnóstico"
  - "Reiniciar - Novo brief"
```

---

*Valor Dominante: RIGOR (a fundação deve ser rocha sólida)*
