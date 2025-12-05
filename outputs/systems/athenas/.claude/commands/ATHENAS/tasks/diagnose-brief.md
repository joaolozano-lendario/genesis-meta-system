---
task-id: diagnose-brief
name: Diagnosticar Brief Narrativo
agent: athenas-orchestrator
version: 1.0.0
purpose: Executar apenas OP-1 (Decodificação) para diagnóstico rápido sem framework completo

workflow-mode: interactive
elicit: true
elicitation-type: guided

prerequisites:
  - ATHENAS system instalado
  - Brief narrativo ou descrição de oferta

inputs:
  - name: product_description
    type: text
    required: true
    description: "Descrição do produto/serviço para diagnóstico"

outputs:
  - type: diagnostic_report
    description: "Reenquadramento narrativo, arquétipo selecionado, e escopo sugerido"

validation:
  success-criteria:
    - "Reenquadramento claro e contra-intuitivo"
    - "Arquétipo selecionado com alta confiança"
    - "DNA narrativo completo identificado"

user-confirmation-required: true
---

# Diagnosticar Brief Narrativo (ATHENAS OP-1 Only)

## Purpose

Este comando executa APENAS a Operação 1 (Decodificação) do pipeline ATHENAS.

Use quando você precisa de:
- Diagnóstico rápido de uma oferta
- Identificação de arquétipo sem criar framework completo
- Reenquadramento narrativo para validar direção
- Input para decisão de prosseguir com framework completo

**NÃO executa:** Físicas narrativas, jornada, ou sistematização

---

## Execution Flow

```
START → Collect Brief → Analyze DNA → Reframe → Select Archetype → Report → END
```

---

## Step 1: Coletar Brief

**USE AskUserQuestion:**

```yaml
AskUserQuestion:
  questions:
    - question: "Descreva o produto/serviço que você quer diagnosticar narrativamente. Inclua: o que é, quem é o público, e qual problema resolve."
      header: "Brief para Diagnóstico"
      multiSelect: false
      options:
        - label: "Vou descrever agora"
          description: "Digite na próxima mensagem"
        - label: "Tenho um documento"
          description: "Forneça caminho para arquivo de brief"
        - label: "Exemplo de brief bom"
          description: "Mostre exemplo de brief bem estruturado"
```

---

## Step 2: Análise de DNA Narrativo

Após receber brief, extrair:

```yaml
dna_narrativo:
  produto:
    nome: "[Nome]"
    categoria: "[Categoria]"
    promessa_central: "[O que promete]"
    diferencial_funcional: "[Como é diferente funcionalmente]"

  audiencia:
    perfil: "[Descrição]"
    dor_primaria: "[Problema principal]"
    dor_secundaria: "[Problemas relacionados]"
    aspiracao_explicita: "[O que dizem que querem]"
    aspiracao_latente: "[O que realmente querem mas não dizem]"

  transformacao:
    estado_atual:
      interno: "[Estado mental/emocional]"
      externo: "[Situação concreta]"
    estado_desejado:
      interno: "[Estado mental/emocional desejado]"
      externo: "[Situação concreta desejada]"
    gap_critico: "[Principal obstáculo entre atual e desejado]"

  contexto:
    mercado: "[Como mercado posiciona esta categoria]"
    concorrencia_direta: "[Como concorrentes se posicionam]"
    saturacao: "[Alta|Média|Baixa]"
    oportunidade_narrativa: "[Espaço não ocupado narrativamente]"
```

---

## Step 3: Reenquadramento Narrativo

**Extended Thinking - análise profunda:**

Perguntas para responder:
1. Qual é a transformação REAL, além da funcional?
2. Que IDENTIDADE o cliente assume no processo?
3. Em que MUNDO simbólico essa transformação acontece?
4. Qual CONFLITO arquetípico está em jogo?
5. Como inverter o posicionamento comum do mercado?

**Output do Reenquadramento:**

```yaml
reenquadramento:
  eixo_narrativo: "[Transformação reenquadrada - ex: 'Não é sobre organizar tarefas, é sobre recuperar soberania do seu tempo']"

  inversao_senso_comum:
    pensamento_comum: "[O que todo mundo diz]"
    inversao_proposta: "[O que VOCÊ diz de diferente]"
    insight_chave: "[Por que a inversão é verdadeira]"

  simbolismo:
    mundo_narrativo: "[Universo simbólico - ex: 'O reino do tempo soberano']"
    protagonista_identidade: "[Quem o cliente SE TORNA - ex: 'Arquiteto do próprio tempo']"
    antagonista_simbolico: "[O que se opõe - ex: 'A tirania da agenda alheia']"

  promessa_evolutiva:
    nivel_1_funcional: "[O que o produto FAZ]"
    nivel_2_transformacional: "[Quem você SE TORNA]"
    nivel_3_transcendental: "[Como você VIVE diferente]"

  diferenciacao_narrativa:
    concorrente_A: "[Como concorrente se posiciona]"
    vs_nossa_narrativa: "[Como NOSSA narrativa é diferente]"
```

---

## Step 4: Seleção de Arquétipo

**Extended Thinking CRÍTICO:**

Analisar fit de MÍNIMO 3 arquétipos candidatos:

**Matriz de Avaliação:**

| Critério | Peso | Arq1 | Arq2 | Arq3 |
|----------|------|------|------|------|
| Fit com transformação | 30% | [0-10] | [0-10] | [0-10] |
| Fit com audiência | 25% | [0-10] | [0-10] | [0-10] |
| Tensão narrativa | 20% | [0-10] | [0-10] | [0-10] |
| Diferenciação mercado | 15% | [0-10] | [0-10] | [0-10] |
| Aplicabilidade prática | 10% | [0-10] | [0-10] | [0-10] |
| **TOTAL PONDERADO** | 100% | [X] | [Y] | [Z] |

**Análise Detalhada de Cada Candidato:**

```yaml
analise_arquetipos:
  candidato_1:
    arquetipo: "[Nome - ex: O Herói]"
    score_ponderado: "[0-10]"

    fit_transformacao:
      score: "[0-10]"
      analise: "[Como este arquétipo suporta a transformação identificada]"

    fit_audiencia:
      score: "[0-10]"
      analise: "[Ressonância com perfil psicográfico da audiência]"

    tensao_narrativa:
      score: "[0-10]"
      conflito_central: "[Que conflito emerge - ex: 'Medo vs Coragem']"
      jornada_tipo: "[Tipo de jornada - ex: 'Chamado à aventura']"

    diferenciacao:
      score: "[0-10]"
      mercado_atual: "[Como mercado usa narrativa similar ou diferente]"
      oportunidade: "[Espaço narrativo disponível]"

    aplicabilidade:
      score: "[0-10]"
      facilidade_implementacao: "[Quão fácil traduzir em conteúdo]"
      versatilidade: "[Funciona em diferentes formatos]"

    forcas:
      - "[Força 1]"
      - "[Força 2]"

    riscos:
      - "[Risco 1]"
      - "[Risco 2]"

  candidato_2:
    # ... mesma estrutura

  candidato_3:
    # ... mesma estrutura
```

**Decisão Final:**

```yaml
arquetipo_selecionado:
  nome: "[Arquétipo vencedor]"
  score: "[Score ponderado]"
  confidence: "[HIGH >= 8.0 | MEDIUM >= 6.0 | LOW < 6.0]"

  racional:
    principal: "[Razão principal da escolha]"
    secundarias:
      - "[Razão 2]"
      - "[Razão 3]"

  manifestacao_prevista:
    fisicas_chave:
      - "[Física narrativa 1 que emerge deste arquétipo]"
      - "[Física narrativa 2 que emerge deste arquétipo]"
      - "[Física narrativa 3 que emerge deste arquétipo]"

    jornada_estrutura: "[Estrutura típica - ex: '3 atos com provação no meio']"

    conflito_primario: "[Tensão principal]"

    tom_comunicacao: "[Tom típico - ex: 'Épico e inspiracional']"

  proximos_passos_sugeridos:
    - "[Próximo passo 1 se fosse criar framework completo]"
    - "[Próximo passo 2]"
```

---

## Step 5: Escopo Sugerido

Baseado no diagnóstico, sugerir escopo de framework:

```yaml
escopo_framework:
  complexidade_estimada: "[Baixa|Média|Alta]"

  justificativa:
    fatores:
      - transformacao_profundidade: "[Superficial|Média|Profunda]"
      - audiencia_maturidade: "[Iniciante|Intermediário|Avançado]"
      - fisicas_quantidade: "[Estimativa: 3-5 físicas]"
      - jornada_extensao: "[Rápida|Média|Longa]"

  recomendacao:
    tipo_framework: "[Express|Standard|Premium]"

    express:
      quando: "Transformação simples, audiência iniciante"
      contém: "3 físicas, jornada 3 atos, conteúdo básico"
      tempo_estimado: "1-2 semanas de desenvolvimento"

    standard:
      quando: "Transformação média, audiência mista"
      contém: "4-5 físicas, jornada 4 fases, conteúdo completo"
      tempo_estimado: "3-4 semanas de desenvolvimento"

    premium:
      quando: "Transformação profunda, audiência avançada"
      contém: "5-7 físicas, jornada 5 estágios, ecossistema completo"
      tempo_estimado: "6-8 semanas de desenvolvimento"

    escolha_sugerida: "[Express|Standard|Premium]"
```

---

## Step 6: Relatório Diagnóstico Final

**Compilar tudo em relatório estruturado:**

```markdown
# DIAGNÓSTICO NARRATIVO

## Produto Analisado
**Nome:** [Nome]
**Categoria:** [Categoria]

## DNA Narrativo Identificado

### Transformação Central
- **Estado Atual:** [Interno + Externo]
- **Estado Desejado:** [Interno + Externo]
- **Gap Crítico:** [Principal obstáculo]

### Audiência
- **Perfil:** [Descrição]
- **Dor Primária:** [Problema]
- **Aspiração Latente:** [O que realmente deseja]

## Reenquadramento Proposto

**Eixo Narrativo:** [Transformação reenquadrada]

**Inversão:** Não é sobre [X], é sobre [Y]

**Mundo Simbólico:** [Universo narrativo]

**Protagonista:** [Identidade que assume]

## Arquétipo Selecionado

**Escolha:** [Nome do arquétipo]
**Confiança:** [Score] - [High/Medium/Low]

**Justificativa Principal:**
[Razão da escolha]

**Manifestação Prevista:**
- Físicas-chave: [Lista]
- Jornada: [Estrutura]
- Conflito: [Tensão principal]

## Diferenciação Competitiva

| Aspecto | Concorrentes | Sua Narrativa |
|---------|--------------|---------------|
| Posicionamento | [Como mercado se posiciona] | [Sua posição única] |
| Promessa | [O que prometem] | [Sua promessa evolutiva] |
| Arquétipo | [Arquétipos comuns no mercado] | [Seu arquétipo] |

## Escopo Recomendado

**Tipo de Framework:** [Express|Standard|Premium]

**Complexidade:** [Baixa|Média|Alta]

**Próximos Passos:**
1. [Passo 1]
2. [Passo 2]
3. [Passo 3]

---

**Diagnóstico gerado por ATHENAS v1.0**
**Data:** [ISO timestamp]
```

---

## User Confirmation

**USE AskUserQuestion** para próximos passos:

```yaml
AskUserQuestion:
  questions:
    - question: "Diagnóstico completo. O arquétipo [ARQUETIPO] faz sentido para [PRODUTO]? Escopo sugerido: [TIPO_FRAMEWORK]."
      header: "Próximos Passos"
      multiSelect: false
      options:
        - label: "Prosseguir com framework completo"
          description: "Executar /ATHENAS:tasks:forge-framework com este diagnóstico"
        - label: "Ajustar diagnóstico"
          description: "Refinar reenquadramento ou arquétipo"
        - label: "Testar outro arquétipo"
          description: "Ver como ficaria com arquétipo diferente"
        - label: "Só isso por enquanto"
          description: "Ficar apenas com diagnóstico, sem criar framework"
        - label: "Exportar relatório"
          description: "Gerar PDF/MD do diagnóstico"
```

---

## Optional: Export Report

Se usuário escolher exportar:

```yaml
export_options:
  format: "[PDF|Markdown|Both]"
  destination: "outputs/diagnostics/{produto-slug}/"
  filename: "diagnostico-narrativo-{timestamp}.{ext}"
```

---

## Quick Reference

```
START → Brief → DNA Analysis → Reframe → Archetype Selection → Scope → Report → END
```

**Time estimate:** 10-15 minutes
**Output:** Diagnostic report with archetype, reframe, and scope
**Next action:** User decides if proceeds to full framework

---

**ATHENAS v1.0.0** | Diagnostic Task (OP-1 Only)
**Use case:** Quick narrative assessment without full framework generation
