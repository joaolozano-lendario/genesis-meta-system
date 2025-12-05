---
task-id: audit-framework
name: Auditar Framework Narrativo Existente
agent: athenas-orchestrator
version: 1.0.0
purpose: Validar framework existente usando rubrica de 9 critérios e 4 stress tests

workflow-mode: interactive
elicit: true
elicitation-type: guided

prerequisites:
  - Framework narrativo existente (próprio ou terceiro)
  - Conhecimento base do produto/audiência

inputs:
  - name: framework_source
    type: file_or_description
    required: true
    description: "Framework a ser auditado (caminho de arquivo ou descrição)"

outputs:
  - type: audit_report
    description: "Scores por critério, gaps identificados, recomendações de melhoria"

validation:
  success-criteria:
    - "Todos os 9 critérios avaliados com justificativa"
    - "Todos os 4 stress tests executados"
    - "Recomendações acionáveis fornecidas"

user-confirmation-required: false
---

# Auditar Framework Narrativo (ATHENAS Audit)

## Purpose

Avaliar a qualidade de um framework narrativo existente usando:
- **Rubrica de 9 Critérios** (escala 1-5 cada)
- **4 Stress Tests** (Pass/Fail)
- **Gap Analysis** (o que está faltando)
- **Recomendações** (como melhorar)

Use para:
- Validar frameworks próprios antes de lançar
- Reverse-engineer frameworks de concorrentes
- Identificar oportunidades de melhoria
- Benchmark de qualidade narrativa

---

## Execution Flow

```
START → Load Framework → Rubric Evaluation → Stress Tests → Gap Analysis → Recommendations → Report → END
```

---

## Step 1: Coletar Framework para Audit

**USE AskUserQuestion:**

```yaml
AskUserQuestion:
  questions:
    - question: "Qual framework você quer auditar?"
      header: "Framework para Auditoria"
      multiSelect: false
      options:
        - label: "Tenho arquivo do framework"
          description: "Forneça caminho para documento"
        - label: "Vou descrever o framework"
          description: "Digite descrição na próxima mensagem"
        - label: "É um framework de concorrente"
          description: "Descreva framework público de terceiro"
        - label: "Framework em URL"
          description: "Forneça link para página/documento"
```

---

## Step 2: Parsear Framework

Extrair elementos estruturais:

```yaml
framework_parseado:
  metadata:
    nome: "[Nome se disponível]"
    autor: "[Autor/Empresa]"
    contexto: "[Produto/serviço que suporta]"

  elementos_identificados:
    tem_arquetipo_explicito: "[Sim|Não|Implícito]"
    arquetipo_inferido: "[Qual arquétipo está sendo usado]"

    tem_fisicas_narrativas: "[Sim|Não]"
    fisicas_identificadas:
      - nome: "[Física 1]"
        descricao: "[Enunciado]"
      # ... outras físicas

    tem_jornada_estruturada: "[Sim|Não]"
    jornada_estrutura: "[3 atos | 4 fases | 5 passos | Outro]"

    tem_reenquadramento: "[Sim|Não]"
    reenquadramento_identificado: "[Qual é a inversão/reenquadramento]"

    promessa_central: "[Qual promessa principal]"

    diferenciacao_visivel: "[Como se diferencia de outros]"
```

---

## Step 3: Rubrica de 9 Critérios

**Avaliar cada critério em escala 1-5:**

| Score | Significado |
|-------|-------------|
| 5 | Excelente - Padrão gold, referência de mercado |
| 4 | Bom - Sólido, poucos ajustes necessários |
| 3 | Médio - Funcional mas com melhorias óbvias |
| 2 | Fraco - Problemas significativos |
| 1 | Muito Fraco - Ausente ou fundamentalmente falho |

### Critério 1: Coerência Arquetípica

```yaml
criterio_1_coerencia_arquetipal:
  score: "[1-5]"

  avaliacao:
    arquetipo_usado: "[Qual arquétipo está em jogo]"
    consistencia: "[Alta|Média|Baixa]"
    manifestacao:
      - "[Como arquétipo se manifesta no framework]"
      - "[Elementos que reforçam o arquétipo]"

  gaps:
    - "[Gap 1 se houver]"
    - "[Gap 2 se houver]"

  justificativa: |
    [Explicação detalhada do score. Por que 5, 4, 3, 2 ou 1?
     Que elementos estão presentes ou ausentes?]

  exemplo_nivel_5: "Framework tem arquétipo claro, todos elementos reforçam a mesma energia, conflito arquetípico bem explorado"
  exemplo_nivel_1: "Sem arquétipo identificável, elementos narrativos contraditórios"
```

### Critério 2: Físicas Contra-Intuitivas

```yaml
criterio_2_fisicas_contra_intuitivas:
  score: "[1-5]"

  avaliacao:
    quantidade_fisicas: "[N físicas identificadas]"
    contra_intuitividade:
      fisica_1:
        nome: "[Nome]"
        inverte_senso_comum: "[Sim|Não]"
        explicacao: "[O que inverte]"
      # ... outras físicas

  gaps:
    - "[Físicas óbvias/clichês em vez de contra-intuitivas]"
    - "[Ausência de físicas explícitas]"

  justificativa: |
    [Por que este score? Quantas físicas são realmente contra-intuitivas?
     Alguma é apenas senso comum reformulado?]

  exemplo_nivel_5: "Cada física inverte expectativa comum, cria 'aha moments', memoráveis"
  exemplo_nivel_1: "Sem físicas ou apenas senso comum óbvio"
```

### Critério 3: Progressão Lógica

```yaml
criterio_3_progressao_logica:
  score: "[1-5]"

  avaliacao:
    tem_estrutura_clara: "[Sim|Não]"
    fases_identificadas:
      - fase: "[Fase 1]"
        objetivo: "[O que acontece]"
      - fase: "[Fase 2]"
        objetivo: "[O que acontece]"

    fluxo:
      linearidade: "[Linear|Cíclico|Caótico]"
      causalidade: "[Cada fase leva logicamente à próxima?]"

  gaps:
    - "[Saltos lógicos não explicados]"
    - "[Fases redundantes]"

  justificativa: |
    [A jornada faz sentido? Progressão é natural ou forçada?]

  exemplo_nivel_5: "Progressão cristalina, cada fase prepara a próxima, sem saltos ou redundância"
  exemplo_nivel_1: "Sem progressão clara, fases aleatórias ou contraditórias"
```

### Critério 4: Aplicabilidade Comercial

```yaml
criterio_4_aplicabilidade_comercial:
  score: "[1-5]"

  avaliacao:
    traduzibilidade:
      pre_venda: "[Fácil|Médio|Difícil] criar conteúdo de marketing"
      pos_venda: "[Fácil|Médio|Difícil] criar currículo/produto"

    versatilidade:
      - "[Funciona em formato X]"
      - "[Funciona em formato Y]"

    escalabilidade:
      - "[Serve para iniciante e avançado?]"
      - "[Adaptável a contextos diferentes?]"

  gaps:
    - "[Muito abstrato para implementar]"
    - "[Só funciona em formato específico]"

  justificativa: |
    [Quão fácil é usar este framework na prática comercial?]

  exemplo_nivel_5: "Framework vira produto/conteúdo naturalmente, altamente versátil"
  exemplo_nivel_1: "Impossível ou muito difícil aplicar comercialmente"
```

### Critério 5: Diferenciação de Mercado

```yaml
criterio_5_diferenciacao_mercado:
  score: "[1-5]"

  avaliacao:
    unicidade:
      - aspecto: "[Aspecto único 1]"
        comum_em_mercado: "[Sim|Não]"
      - aspecto: "[Aspecto único 2]"
        comum_em_mercado: "[Sim|Não]"

    posicionamento:
      vs_concorrente_A: "[Como difere]"
      vs_concorrente_B: "[Como difere]"

    memorabilidade: "[Fácil|Médio|Difícil] de lembrar e referenciar"

  gaps:
    - "[Elementos genéricos demais]"
    - "[Cópia de framework conhecido]"

  justificativa: |
    [Este framework se destaca ou é mais do mesmo?]

  exemplo_nivel_5: "Radicalmente diferente, cria nova categoria, altamente memorável"
  exemplo_nivel_1: "Indistinguível de outros frameworks do mercado"
```

### Critério 6: Profundidade Transformacional

```yaml
criterio_6_profundidade_transformacional:
  score: "[1-5]"

  avaliacao:
    nivel_transformacao:
      funcional: "[Muda o que você FAZ?]"
      identitario: "[Muda quem você É?]"
      transcendental: "[Muda como você VIVE?]"

    gap_coberto:
      estado_inicial: "[Onde começa]"
      estado_final: "[Onde termina]"
      amplitude: "[Superficial|Média|Profunda]"

  gaps:
    - "[Só transformação superficial/funcional]"
    - "[Promessa não suportada por jornada]"

  justificativa: |
    [Qual profundidade real de transformação este framework oferece?]

  exemplo_nivel_5: "Transformação identitária profunda, novo modo de vida"
  exemplo_nivel_1: "Apenas mudança superficial de comportamento"
```

### Critério 7: Clareza Comunicacional

```yaml
criterio_7_clareza_comunicacional:
  score: "[1-5]"

  avaliacao:
    simplicidade:
      - "[Conceitos são simples de entender?]"
      - "[Linguagem acessível ou jargão excessivo?]"

    estrutura_visual:
      - "[Framework tem estrutura visual clara?]"
      - "[Fácil de representar graficamente?]"

    pitch_test:
      teste: "Consegue explicar em 30 segundos?"
      resultado: "[Sim|Não]"
      transcricao: "[Como seria o pitch]"

  gaps:
    - "[Conceitos obscuros]"
    - "[Estrutura confusa]"

  justificativa: |
    [Quão fácil é COMUNICAR este framework?]

  exemplo_nivel_5: "Cristalino, qualquer pessoa entende em minutos"
  exemplo_nivel_1: "Confuso, requer estudo extensivo para compreender"
```

### Critério 8: Escalabilidade

```yaml
criterio_8_escalabilidade:
  score: "[1-5]"

  avaliacao:
    adaptabilidade_audiencia:
      iniciante: "[Framework serve para iniciante?]"
      intermediario: "[Framework serve para intermediário?]"
      avancado: "[Framework serve para avançado?]"

    adaptabilidade_contexto:
      - contexto: "[Contexto 1]"
        aplicavel: "[Sim|Não]"
      - contexto: "[Contexto 2]"
        aplicavel: "[Sim|Não]"

    modularidade:
      - "[Framework pode ser usado parcialmente?]"
      - "[Módulos independentes ou acoplados?]"

  gaps:
    - "[Só funciona para nível específico]"
    - "[Contexto muito estreito]"

  justificativa: |
    [Framework escala para diferentes níveis e contextos?]

  exemplo_nivel_5: "Universal, adapta-se a qualquer nível e contexto"
  exemplo_nivel_1: "Funciona apenas em cenário muito específico"
```

### Critério 9: Memorabilidade

```yaml
criterio_9_memorabilidade:
  score: "[1-5]"

  avaliacao:
    elementos_memoraveis:
      - tipo: "[Metáfora|Nome|Estrutura]"
        elemento: "[O que é]"
        memoravel: "[Sim|Não]"

    teste_recall:
      teste: "Após ler, consegue lembrar elementos principais?"
      elementos_lembrados: "[Lista]"
      elementos_esquecidos: "[Lista]"

    sharability:
      - "[Framework é fácil de compartilhar/ensinar?]"
      - "[Tem 'soundbites' memoráveis?]"

  gaps:
    - "[Elementos genéricos sem gancho]"
    - "[Estrutura complexa demais para lembrar]"

  justificativa: |
    [Quão memorável é este framework?]

  exemplo_nivel_5: "Impossível esquecer, vira parte do vocabulário da pessoa"
  exemplo_nivel_1: "Esquecível, sem elementos que grudam na mente"
```

---

## Step 4: Calcular Score Total da Rubrica

```yaml
rubrica_summary:
  scores:
    criterio_1: "[1-5]"
    criterio_2: "[1-5]"
    criterio_3: "[1-5]"
    criterio_4: "[1-5]"
    criterio_5: "[1-5]"
    criterio_6: "[1-5]"
    criterio_7: "[1-5]"
    criterio_8: "[1-5]"
    criterio_9: "[1-5]"

  total:
    pontos: "[Soma dos 9 scores]"
    max_possivel: 45
    percentual: "[(Total / 45) * 100]%"

  rating:
    score_percentual: "[X]%"
    categoria: |
      90-100%: MASTERPIECE (Referência de mercado)
      80-89%: EXCELLENT (Muito forte, poucos ajustes)
      70-79%: GOOD (Sólido, melhorias claras)
      60-69%: AVERAGE (Funcional, gaps significativos)
      50-59%: BELOW AVERAGE (Problemas importantes)
      <50%: WEAK (Refazer componentes essenciais)

  status: "[MASTERPIECE|EXCELLENT|GOOD|AVERAGE|BELOW_AVERAGE|WEAK]"
```

---

## Step 5: Stress Tests (4 Testes)

### Test 1: Pitch de 30 Segundos

```yaml
stress_test_1_pitch:
  desafio: "Explique o framework para um leigo em 30 segundos"

  execucao:
    transcricao: |
      [Escrever o pitch de 30 segundos aqui]

  avaliacao:
    critérios:
      - completo: "[Incluiu eixo central?]"
      - claro: "[Leigo entenderia?]"
      - memoravel: "[Gruda na mente?]"
      - diferenciado: "[Soa único?]"

  resultado: "[PASS|FAIL]"

  justificativa: |
    [Por que passou ou falhou?]
```

### Test 2: Diferenciação de Concorrente

```yaml
stress_test_2_diferenciacao:
  desafio: "Como este framework difere de [Concorrente X no mesmo mercado]?"

  execucao:
    concorrente_escolhido: "[Nome do concorrente ou framework similar]"

    comparacao:
      aspecto_1:
        concorrente: "[Como concorrente aborda]"
        framework_auditado: "[Como este framework aborda]"
        diferenca: "[Significativa|Superficial|Nenhuma]"

      aspecto_2:
        concorrente: "[Como concorrente aborda]"
        framework_auditado: "[Como este framework aborda]"
        diferenca: "[Significativa|Superficial|Nenhuma]"

      aspecto_3:
        concorrente: "[Como concorrente aborda]"
        framework_auditado: "[Como este framework aborda]"
        diferenca: "[Significativa|Superficial|Nenhuma]"

  avaliacao:
    diferencas_significativas: "[Quantidade]"
    veredito: "[Claramente diferente|Sutilmente diferente|Muito similar]"

  resultado: "[PASS >= 2 diferenças significativas | FAIL < 2]"

  justificativa: |
    [Análise da diferenciação real]
```

### Test 3: Aplicação Imediata

```yaml
stress_test_3_aplicacao_imediata:
  desafio: "Cliente pode aplicar algo HOJE após conhecer o framework?"

  execucao:
    acao_imediata_possivel: "[Sim|Não]"

    se_sim:
      acao: "[Qual ação concreta]"
      tempo_necessario: "[Tempo para executar]"
      resultado_esperado: "[O que muda]"

    se_nao:
      bloqueio: "[Por que não pode aplicar hoje]"
      quando_pode: "[Quando poderia aplicar]"

  avaliacao:
    critérios:
      - concreta: "[Ação é específica e executável?]"
      - acessivel: "[Não requer recursos extraordinários?]"
      - valiosa: "[Gera valor real mesmo pequeno?]"

  resultado: "[PASS se há ação imediata valiosa | FAIL se não há]"

  justificativa: |
    [Por que passou ou falhou?]
```

### Test 4: Escala de Audiência

```yaml
stress_test_4_escala_audiencia:
  desafio: "Framework funciona para iniciante E avançado?"

  execucao:
    cenario_iniciante:
      aplicavel: "[Sim|Não]"
      adaptacao: "[Como framework se adapta]"
      valor: "[O que iniciante ganha]"

    cenario_avancado:
      aplicavel: "[Sim|Não]"
      adaptacao: "[Como framework se adapta]"
      valor: "[O que avançado ganha]"

    flexibilidade:
      modular: "[Framework é modular?]"
      profundidades_multiplas: "[Oferece camadas de profundidade?]"

  avaliacao:
    serve_ambos: "[Sim|Parcialmente|Não]"
    qualidade_adaptacao: "[Natural|Forçada|Impossível]"

  resultado: "[PASS se serve ambos naturalmente | FAIL se só serve um nível]"

  justificativa: |
    [Análise da escalabilidade]
```

### Stress Tests Summary

```yaml
stress_tests_summary:
  test_1_pitch: "[PASS|FAIL]"
  test_2_diferenciacao: "[PASS|FAIL]"
  test_3_aplicacao: "[PASS|FAIL]"
  test_4_escala: "[PASS|FAIL]"

  total_passed: "[N/4]"

  rating:
    4_passed: "STRESS-RESISTANT (Framework robusto)"
    3_passed: "SOLID (Bom mas com 1 fraqueza)"
    2_passed: "FRAGILE (Melhorias necessárias)"
    0-1_passed: "BRITTLE (Problemas estruturais)"

  status: "[STRESS-RESISTANT|SOLID|FRAGILE|BRITTLE]"
```

---

## Step 6: Gap Analysis

Identificar o que está faltando ou pode melhorar:

```yaml
gap_analysis:
  critical_gaps:
    - gap: "[Gap crítico 1]"
      impacto: "[Alto|Médio|Baixo]"
      recomendacao: "[Como resolver]"

  improvement_opportunities:
    - area: "[Área de melhoria 1]"
      score_atual: "[Score atual]"
      score_potencial: "[Score se melhorar]"
      acao: "[O que fazer]"

  quick_wins:
    - acao: "[Melhoria rápida 1]"
      esforco: "[Baixo|Médio|Alto]"
      impacto: "[Mudança esperada no score]"
```

---

## Step 7: Recomendações Acionáveis

```yaml
recomendacoes:
  prioridade_alta:
    - titulo: "[Recomendação 1]"
      problema: "[O que está ruim]"
      solucao: "[Como melhorar]"
      impacto_esperado: "[Melhoria no score]"

  prioridade_media:
    - titulo: "[Recomendação 2]"
      problema: "[O que pode melhorar]"
      solucao: "[Como melhorar]"
      impacto_esperado: "[Melhoria no score]"

  prioridade_baixa:
    - titulo: "[Polimento 1]"
      problema: "[Pequeno detalhe]"
      solucao: "[Como polir]"
      impacto_esperado: "[Pequena melhoria]"
```

---

## Step 8: Relatório Final de Auditoria

```markdown
# AUDITORIA DE FRAMEWORK NARRATIVO

## Framework Auditado
**Nome:** [Nome]
**Autor:** [Autor/Empresa]
**Contexto:** [Produto/serviço]

---

## RUBRICA DE 9 CRITÉRIOS

| Critério | Score | Justificativa |
|----------|-------|---------------|
| 1. Coerência Arquetípica | [X/5] | [Resumo] |
| 2. Físicas Contra-Intuitivas | [X/5] | [Resumo] |
| 3. Progressão Lógica | [X/5] | [Resumo] |
| 4. Aplicabilidade Comercial | [X/5] | [Resumo] |
| 5. Diferenciação de Mercado | [X/5] | [Resumo] |
| 6. Profundidade Transformacional | [X/5] | [Resumo] |
| 7. Clareza Comunicacional | [X/5] | [Resumo] |
| 8. Escalabilidade | [X/5] | [Resumo] |
| 9. Memorabilidade | [X/5] | [Resumo] |
| **TOTAL** | **[X/45]** | **[Y%]** |

**Rating:** [MASTERPIECE|EXCELLENT|GOOD|AVERAGE|BELOW_AVERAGE|WEAK]

---

## STRESS TESTS

| Test | Resultado | Observação |
|------|-----------|------------|
| 1. Pitch 30s | [PASS/FAIL] | [Nota] |
| 2. Diferenciação | [PASS/FAIL] | [Nota] |
| 3. Aplicação Imediata | [PASS/FAIL] | [Nota] |
| 4. Escala Audiência | [PASS/FAIL] | [Nota] |

**Tests Passed:** [N/4] - [STRESS-RESISTANT|SOLID|FRAGILE|BRITTLE]

---

## GAPS IDENTIFICADOS

### Críticos
1. [Gap 1]
2. [Gap 2]

### Oportunidades
1. [Oportunidade 1]
2. [Oportunidade 2]

---

## RECOMENDAÇÕES

### Prioridade Alta
1. **[Título]:** [Solução]

### Prioridade Média
1. **[Título]:** [Solução]

### Quick Wins
1. **[Título]:** [Ação rápida]

---

## VEREDICTO FINAL

**Score Geral:** [X%]
**Status Stress Tests:** [N/4 passed]

**Conclusão:**
[Parágrafo resumindo o estado geral do framework e principal recomendação]

---

**Auditoria gerada por ATHENAS v1.0**
**Data:** [ISO timestamp]
```

---

## Optional: Export Audit Report

```yaml
export_options:
  format: "[PDF|Markdown|Both]"
  destination: "outputs/audits/{framework-slug}/"
  filename: "audit-report-{timestamp}.{ext}"
```

---

## Quick Reference

```
START → Load Framework → Rubric (9 criteria) → Stress Tests (4 tests) → Gap Analysis → Recommendations → Report → END
```

**Time estimate:** 20-30 minutes
**Output:** Comprehensive audit report with scores, gaps, and recommendations
**Use case:** Quality validation before launch or competitive analysis

---

**ATHENAS v1.0.0** | Framework Audit Task
**Rubric:** 9 criteria, scale 1-5
**Stress Tests:** 4 tests, Pass/Fail
**Output:** Actionable recommendations for improvement
