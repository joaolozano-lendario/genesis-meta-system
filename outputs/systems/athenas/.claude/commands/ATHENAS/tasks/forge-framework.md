---
task-id: forge-framework
name: Forjar Framework Narrativo Completo
agent: athenas-orchestrator
version: 1.0.0
purpose: Pipeline completo OP-1 → OP-2 → OP-3 → OP-4 para criação de frameworks narrativos

workflow-mode: interactive
elicit: true
elicitation-type: guided

state-of-art-features:
  - TodoWrite para tracking de progresso visível
  - AskUserQuestion para todos os gates (G1-G4)
  - Task tool para operações paralelas quando possível
  - Extended thinking para seleção de arquétipo
  - Validação em cada protocolo

prerequisites:
  - ATHENAS system instalado
  - Brief narrativo disponível (usuário fornece)
  - Output directory: outputs/frameworks/{slug}/

inputs:
  - name: narrative_brief
    type: text
    required: true
    description: "Descrição do produto/serviço para criar framework narrativo"

outputs:
  - path: "outputs/frameworks/{slug}/"
    description: Framework narrativo completo com físicas narrativas

validation:
  success-criteria:
    - "Todos os 4 protocolos completados"
    - "Todos os gates (G1-G4) aprovados pelo usuário"
    - "Score de qualidade >= 80% (rubrica de 9 critérios)"

user-confirmation-required: true
---

# Forjar Framework Narrativo Completo (ATHENAS v1.0)

## CRITICAL: Primeiras Ações na Execução

Quando este comando é executado, Claude DEVE realizar estas ações em ordem:

### Passo 1: Inicializar Tracking de Progresso

**IMEDIATAMENTE use TodoWrite** para criar progresso visível:

```yaml
TodoWrite:
  todos:
    - content: "OP-1: Decodificar brief narrativo"
      status: "in_progress"
      activeForm: "Decodificando brief narrativo"
    - content: "G1: Validar reenquadramento e arquétipo"
      status: "pending"
      activeForm: "Validando reenquadramento"
    - content: "OP-2: Construir físicas narrativas"
      status: "pending"
      activeForm: "Construindo físicas narrativas"
    - content: "G2: Aprovar físicas narrativas"
      status: "pending"
      activeForm: "Aprovando físicas"
    - content: "OP-3: Mapear jornada transformacional"
      status: "pending"
      activeForm: "Mapeando jornada"
    - content: "G3: Validar arco transformacional"
      status: "pending"
      activeForm: "Validando arco"
    - content: "OP-4: Sistematizar framework"
      status: "pending"
      activeForm: "Sistematizando framework"
    - content: "G4: Aprovação final do framework"
      status: "pending"
      activeForm: "Aprovação final"
```

### Passo 2: Read Knowledge Base

**Use parallel Read** para eficiência:

```yaml
parallel_reads:
  - outputs/systems/athenas/knowledge/archetypos.yaml
  - outputs/systems/athenas/knowledge/fisicas-narrativas.yaml
  - outputs/systems/athenas/knowledge/rubrica-validacao.yaml
  - outputs/systems/athenas/templates/framework-template.yaml
```

### Passo 3: Começar Pipeline

Agora proceda com OP-1.

---

## OPERAÇÃO 1: DECODIFICAÇÃO (Análise e Reenquadramento)

### 1.1 Coletar Brief Narrativo

**USE AskUserQuestion** com este padrão exato:

```yaml
AskUserQuestion:
  questions:
    - question: "Qual produto/serviço você quer transformar em narrativa? Descreva sua oferta e público-alvo."
      header: "Brief Narrativo"
      multiSelect: false
      options:
        - label: "Vou descrever agora"
          description: "Digite sua descrição na próxima mensagem"
        - label: "Tenho um arquivo"
          description: "Forneça o caminho para documento de brief"
        - label: "Mostre exemplos"
          description: "Ver exemplos de briefs narrativos primeiro"
```

### 1.2 Análise de DNA Narrativo

Após receber input do usuário, extrair e estruturar:

```yaml
dna_narrativo:
  produto:
    nome: "[Nome do produto/serviço]"
    categoria: "[Categoria]"
    promessa_central: "[Promessa principal]"

  audiencia:
    perfil: "[Quem é]"
    dor_primaria: "[Problema principal]"
    aspiracao: "[O que deseja alcançar]"

  transformacao:
    estado_atual: "[Onde está hoje]"
    estado_desejado: "[Onde quer chegar]"
    gap_critico: "[O que impede a transformação]"

  contexto:
    mercado: "[Contexto de mercado]"
    concorrencia: "[Como outros posicionam]"
    diferenciais: "[O que torna único]"
```

### 1.3 Reenquadramento Narrativo

**Extended Thinking para reenquadramento:**

Considere:
- Qual a transformação REAL além do produto?
- Que IDENTIDADE o cliente assume no processo?
- Qual MUNDO simbólico contém essa transformação?
- Que CONFLITO arquetípico está em jogo?

```yaml
reenquadramento:
  eixo_narrativo: "[Transformação central reenquadrada]"
  simbolismo: "[Mundo simbólico que contém a jornada]"
  conflito_central: "[Tensão arquetípica principal]"
  promessa_evolutiva: "[Não é sobre X, é sobre Y]"
```

### 1.4 Seleção de Arquétipo

**Extended Thinking CRÍTICO - use análise profunda:**

**Matriz de Decisão Arquetípica:**

| Fator | Herói | Mentor | Rebelde | Criador | Explorador | Mago | Governante | Amante | Bobo |
|-------|-------|--------|---------|---------|------------|------|------------|--------|------|
| Tipo transformação | Conquista | Sabedoria | Revolução | Criação | Descoberta | Magia | Ordem | Conexão | Leveza |
| Energia dominante | Coragem | Ensino | Ruptura | Expressão | Liberdade | Poder | Controle | Paixão | Alegria |
| Conflito típico | Medo vs Ação | Ignorância vs Luz | Conformismo vs Mudança | Vazio vs Criação | Aprisionamento vs Abertura | Impotência vs Domínio | Caos vs Estrutura | Solidão vs União | Seriedade vs Leveza |
| Público ideal | Aspiracional | Buscador | Insatisfeito | Expressivo | Aventureiro | Visionário | Líder | Relacional | Livre |

**Análise Multicritério:**

Para cada arquétipo candidato (mínimo 3), avaliar:

```yaml
analise_arquetipos:
  arquetipo_1:
    nome: "[Nome do arquétipo]"
    fit_score: "[0-10]"
    justificativa:
      transformacao: "[Como o arquétipo suporta a transformação]"
      audiencia: "[Fit com perfil da audiência]"
      conflito: "[Tensão narrativa que emerge]"
      diferenciacao: "[Como se destaca no mercado]"
    forcas: ["[Força 1]", "[Força 2]"]
    riscos: ["[Risco 1]", "[Risco 2]"]

  arquetipo_2:
    # ... mesma estrutura

  arquetipo_3:
    # ... mesma estrutura
```

**Decisão Final:**

```yaml
arquetipo_selecionado:
  nome: "[Arquétipo escolhido]"
  confidence: "[HIGH|MEDIUM|LOW]"
  racional: "[Por que este arquétipo é o melhor fit]"

  manifestacao:
    fisicas_chave: ["[Física 1]", "[Física 2]", "[Física 3]"]
    jornada_tipo: "[Tipo de jornada]"
    conflito_primario: "[Conflito principal]"

  diferenciais_narrativos:
    - "[Diferencial 1 vs concorrência]"
    - "[Diferencial 2 vs concorrência]"
```

### 1.5 Update Progress

**TodoWrite:** Mark OP-1 complete, G1 in_progress

---

## GATE G1: Checkpoint de Reenquadramento

**USE AskUserQuestion** para aprovação do gate:

```yaml
AskUserQuestion:
  questions:
    - question: "Reenquadrei sua oferta como: [EIXO_NARRATIVO]. O arquétipo selecionado é [ARQUETIPO] porque [JUSTIFICATIVA]. Isso ressoa com sua visão?"
      header: "G1 - Validação de Reenquadramento"
      multiSelect: false
      options:
        - label: "Sim, perfeito"
          description: "Reenquadramento captura a essência, prosseguir para físicas"
        - label: "Quase, mas..."
          description: "Está perto, vou fazer ajustes pequenos"
        - label: "Não, refazer"
          description: "Voltar e reenquadrar com novas informações"
        - label: "Mostrar outros arquétipos"
          description: "Ver outras opções arquetípicas antes de decidir"
```

**On approval:** Mark G1 complete, proceed to OP-2
**On rejection:** Return to OP-1 with clarification

---

## OPERAÇÃO 2: CONSTRUÇÃO (Físicas Narrativas)

### 2.1 Extended Thinking para Físicas

**IMPORTANTE:** Físicas narrativas são as REGRAS que governam o mundo da transformação.

**Checklist de Consideração:**
- [ ] Quais são as 3-5 leis que regem esta transformação?
- [ ] Cada física é contra-intuitiva? (boa narrativa inverte senso comum)
- [ ] As físicas criam um SISTEMA coeso?
- [ ] Há progressão lógica entre as físicas?
- [ ] Cada física pode virar um "módulo" ou "fase"?

### 2.2 Construir Físicas Narrativas

Para o arquétipo selecionado, criar 3-5 físicas:

```yaml
fisicas_narrativas:
  fisica_1:
    nome: "[Nome da Física - ex: Lei da Preparação Antes do Salto]"
    enunciado: "[Descrição da lei/princípio]"
    contra_intuitivo: "[Por que isso inverte o senso comum]"
    aplicacao:
      fase_jornada: "[Onde na jornada esta física atua]"
      exemplo_concreto: "[Como isso se manifesta no produto/serviço]"
    anti_pattern: "[O que NÃO fazer - violação desta física]"

  fisica_2:
    # ... mesma estrutura

  fisica_3:
    # ... mesma estrutura
```

### 2.3 Validar Coesão Sistêmica

**Checklist de Coesão:**

```yaml
validacao_sistema:
  progressao_logica:
    status: "[PASS/FAIL]"
    verificacao: "As físicas têm ordem lógica de progressão?"

  cobertura_jornada:
    status: "[PASS/FAIL]"
    verificacao: "As físicas cobrem início, meio e fim da transformação?"

  nao_redundancia:
    status: "[PASS/FAIL]"
    verificacao: "Cada física adiciona algo único?"

  contra_intuitividade:
    status: "[PASS/FAIL]"
    verificacao: "Cada física inverte algum senso comum?"

  aplicabilidade:
    status: "[PASS/FAIL]"
    verificacao: "Cada física pode virar conteúdo/módulo/fase?"
```

### 2.4 Update Progress

**TodoWrite:** Mark OP-2 complete, G2 in_progress

---

## GATE G2: Checkpoint de Físicas Narrativas

**USE AskUserQuestion:**

```yaml
AskUserQuestion:
  questions:
    - question: "Construí [N] físicas narrativas para o arquétipo [ARQUETIPO]: [LISTA_FÍSICAS]. Essas leis capturam a essência da transformação?"
      header: "G2 - Validação de Físicas"
      multiSelect: false
      options:
        - label: "Aprovado"
          description: "Físicas estão sólidas, prosseguir para jornada"
        - label: "Ajustar físicas"
          description: "Refinar ou substituir alguma física específica"
        - label: "Adicionar mais"
          description: "Preciso de mais físicas para cobrir a transformação"
        - label: "Simplificar"
          description: "Muitas físicas, focar nas essenciais"
```

**On approval:** Mark G2 complete, proceed to OP-3

---

## OPERAÇÃO 3: MAPEAMENTO (Jornada Transformacional)

### 3.1 Estruturar Arco de Transformação

**Baseado no arquétipo e físicas, criar estrutura de jornada:**

```yaml
jornada_transformacional:
  estrutura: "[3 atos | 4 fases | 5 estágios - definir modelo]"

  ato_1_setup:
    nome: "[Nome do ato]"
    objetivo: "[O que acontece aqui]"
    fisicas_ativas: ["[Física X]", "[Física Y]"]
    estado_protagonista:
      interno: "[Estado mental/emocional]"
      externo: "[Situação concreta]"
    conteudo_sugerido:
      - "[Tipo de conteúdo 1]"
      - "[Tipo de conteúdo 2]"

  ato_2_confrontation:
    nome: "[Nome do ato]"
    objetivo: "[O que acontece aqui]"
    fisicas_ativas: ["[Física X]", "[Física Y]"]
    estado_protagonista:
      interno: "[Estado mental/emocional]"
      externo: "[Situação concreta]"
    ponto_virada: "[Momento crítico de decisão/mudança]"
    conteudo_sugerido:
      - "[Tipo de conteúdo 1]"
      - "[Tipo de conteúdo 2]"

  ato_3_resolution:
    nome: "[Nome do ato]"
    objetivo: "[O que acontece aqui]"
    fisicas_ativas: ["[Física X]", "[Física Y]"]
    estado_protagonista:
      interno: "[Estado mental/emocional transformado]"
      externo: "[Nova realidade conquistada]"
    conteudo_sugerido:
      - "[Tipo de conteúdo 1]"
      - "[Tipo de conteúdo 2]"
```

### 3.2 Mapear Touchpoints

**Para cada fase, definir pontos de contato:**

```yaml
touchpoints:
  fase_1:
    conteudo_pre_venda:
      - tipo: "[VSL | Blog | Webinar | etc]"
        tema: "[Tema específico]"
        fisica_aplicada: "[Qual física]"
        objetivo: "[Awareness | Consideração | Decisão]"

    conteudo_pos_venda:
      - tipo: "[Módulo | Aula | Workshop | etc]"
        tema: "[Tema específico]"
        fisica_aplicada: "[Qual física]"
        transformacao_micro: "[Mini-transformação esperada]"

  # ... repetir para outras fases
```

### 3.3 Update Progress

**TodoWrite:** Mark OP-3 complete, G3 in_progress

---

## GATE G3: Checkpoint de Jornada

**USE AskUserQuestion:**

```yaml
AskUserQuestion:
  questions:
    - question: "A jornada mapeada tem [N] fases: [RESUMO_FASES]. O arco transformacional está completo e aplicável ao seu negócio?"
      header: "G3 - Validação de Jornada"
      multiSelect: false
      options:
        - label: "Aprovado"
          description: "Jornada está clara e aplicável, sistematizar framework"
        - label: "Ajustar fases"
          description: "Modificar estrutura ou progressão das fases"
        - label: "Refinar touchpoints"
          description: "Ajustar tipos de conteúdo ou aplicação das físicas"
        - label: "Voltar às físicas"
          description: "Jornada não flui, revisar físicas narrativas"
```

**On approval:** Mark G3 complete, proceed to OP-4

---

## OPERAÇÃO 4: SISTEMATIZAÇÃO (Framework Final)

### 4.1 Compilar Framework Completo

**Criar documento master do framework:**

```yaml
framework_narrativo:
  metadata:
    nome: "[Nome do Framework]"
    slug: "[kebab-case-slug]"
    versao: "1.0.0"
    data_criacao: "[ISO timestamp]"
    arquetipo: "[Arquétipo selecionado]"

  identidade_narrativa:
    eixo_central: "[Reenquadramento principal]"
    promessa_evolutiva: "[Não é sobre X, é sobre Y]"
    mundo_simbolico: "[Universo narrativo]"
    conflito_arquetipico: "[Tensão principal]"

  fisicas_narrativas:
    # [Lista completa das físicas com detalhes]

  jornada_transformacional:
    # [Estrutura completa da jornada]

  aplicacao_pratica:
    conteudo_pre_venda:
      - "[Peça 1]"
      - "[Peça 2]"

    conteudo_pos_venda:
      curriculo:
        - modulo: "[Módulo 1]"
          fisica_base: "[Física X]"
        - modulo: "[Módulo 2]"
          fisica_base: "[Física Y]"

    linguagem_marca:
      vocabulario_chave: ["[Termo 1]", "[Termo 2]"]
      metaforas: ["[Metáfora 1]", "[Metáfora 2]"]
      tom: "[Tom de voz]"
```

### 4.2 Audit com Rubrica de 9 Critérios

**Avaliar framework em escala 1-5 para cada critério:**

```yaml
rubrica_validacao:
  criterio_1_coerencia_arquetipal:
    score: "[1-5]"
    justificativa: "[Por que este score]"

  criterio_2_fisicas_contra_intuitivas:
    score: "[1-5]"
    justificativa: "[Por que este score]"

  criterio_3_progressao_logica:
    score: "[1-5]"
    justificativa: "[Por que este score]"

  criterio_4_aplicabilidade_comercial:
    score: "[1-5]"
    justificativa: "[Por que este score]"

  criterio_5_diferenciacao_mercado:
    score: "[1-5]"
    justificativa: "[Por que este score]"

  criterio_6_profundidade_transformacional:
    score: "[1-5]"
    justificativa: "[Por que este score]"

  criterio_7_clareza_comunicacional:
    score: "[1-5]"
    justificativa: "[Por que este score]"

  criterio_8_escalabilidade:
    score: "[1-5]"
    justificativa: "[Por que este score]"

  criterio_9_memorabilidade:
    score: "[1-5]"
    justificativa: "[Por que este score]"

  score_total:
    pontos: "[Soma / 45]"
    percentual: "[(Soma / 45) * 100]%"
    status: "[EXCELLENT >= 85% | GOOD >= 70% | NEEDS_WORK < 70%]"
```

### 4.3 Aplicar 4 Stress Tests

```yaml
stress_tests:
  test_1_pitch_30_segundos:
    desafio: "Explique o framework em 30 segundos para leigo"
    resultado: "[PASS/FAIL]"
    transcricao: "[O que foi dito]"

  test_2_diferenciacao_concorrente:
    desafio: "Como este framework difere de [Concorrente X]?"
    resultado: "[PASS/FAIL]"
    diferenciacao: "[Resposta clara]"

  test_3_aplicacao_imediata:
    desafio: "Cliente pode aplicar algo HOJE após conhecer o framework?"
    resultado: "[PASS/FAIL]"
    acao_imediata: "[O que fazer hoje]"

  test_4_escala_audiencia:
    desafio: "Framework funciona para iniciante E avançado?"
    resultado: "[PASS/FAIL]"
    adaptacao: "[Como se adapta a níveis diferentes]"
```

### 4.4 Gerar Assets Finais

**Use Task tool para geração paralela:**

```yaml
parallel_asset_generation:
  block_1:
    - task: "Gerar PDF do Framework Completo"
      template: "outputs/systems/athenas/templates/framework-pdf.md"
      output: "outputs/frameworks/{slug}/framework-completo.pdf"

    - task: "Gerar Slide Deck de Apresentação"
      template: "outputs/systems/athenas/templates/framework-slides.md"
      output: "outputs/frameworks/{slug}/apresentacao.pdf"

  block_2:
    - task: "Gerar Documento de Implementação"
      template: "outputs/systems/athenas/templates/guia-implementacao.md"
      output: "outputs/frameworks/{slug}/guia-implementacao.md"

    - task: "Gerar Checklist de Validação"
      output: "outputs/frameworks/{slug}/checklist-validacao.md"
```

### 4.5 Update Progress

**TodoWrite:** Mark OP-4 complete, G4 in_progress

---

## GATE G4: Aprovação Final (CRITICAL)

**USE AskUserQuestion** para decisão final:

```yaml
AskUserQuestion:
  questions:
    - question: "Framework [NOME] gerado com score [SCORE]%. [RESUMO_EXECUTIVO]. Pronto para usar?"
      header: "G4 - Aprovação Final"
      multiSelect: false
      options:
        - label: "Aprovar e exportar"
          description: "Framework está pronto para uso e implementação"
        - label: "Aprovar com ressalvas"
          description: "Usável mas com limitações conhecidas"
        - label: "Refinar critérios baixos"
          description: "Melhorar critérios que tiveram score < 4"
        - label: "Rejeitar - refazer"
          description: "Problemas estruturais, precisa refazer operações"
```

---

## POST-GENERATION: Export & Documentation

### Write Final Manifest

```yaml
# outputs/frameworks/{slug}/manifest.yaml
framework:
  nome: "[Nome]"
  slug: "[slug]"
  arquetipo: "[Arquétipo]"
  score_qualidade: "[Score]%"
  data_criacao: "[ISO timestamp]"

  arquivos_gerados:
    - framework-completo.pdf
    - apresentacao.pdf
    - guia-implementacao.md
    - checklist-validacao.md

  metricas:
    rubrica_total: "[X/45]"
    stress_tests_passed: "[N/4]"

  status: "COMPLETE"
```

---

## Final TodoWrite Update

```yaml
TodoWrite:
  todos:
    - content: "OP-1: Decodificar brief narrativo"
      status: "completed"
      activeForm: "Decodificando brief narrativo"
    - content: "G1: Validar reenquadramento e arquétipo"
      status: "completed"
      activeForm: "Validando reenquadramento"
    # ... all items marked completed
    - content: "G4: Aprovação final do framework"
      status: "completed"
      activeForm: "Aprovação final"
```

---

## Error Recovery

| Error | Recovery |
|-------|----------|
| User rejeita G1 | Return to OP-1, refazer reenquadramento/arquétipo |
| User rejeita G2 | Refinar físicas narrativas, validar coesão |
| User rejeita G3 | Ajustar jornada ou voltar para físicas |
| Rubrica < 70% | Identificar critérios baixos, refinar framework |
| Stress test falha | Rever elemento específico que falhou |
| User rejeita G4 | Escolher operação específica para refazer |

---

## Quick Reference

```
START → TodoWrite(init) → Read(knowledge) → OP-1 → G1 → OP-2 → G2 →
        OP-3 → G3 → OP-4 → Rubrica → Stress Tests → G4 → Export → END
```

**Gates requiring AskUserQuestion:** G1, G2, G3, G4
**Extended thinking:** OP-1 (arquétipo), OP-2 (físicas)
**Parallel generation:** OP-4 (assets finais)

---

**ATHENAS v1.0.0** | Framework Narrativo Generation Task
**Features:** TodoWrite, AskUserQuestion, Extended Thinking, Rubrica 9-Critérios, 4 Stress Tests
**Pipeline:** 4 Operações, 4 Gates, Full Narrative Framework
