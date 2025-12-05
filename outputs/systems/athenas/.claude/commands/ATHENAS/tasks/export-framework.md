---
task-id: export-framework
name: Exportar Framework Narrativo
agent: athenas-orchestrator
version: 1.0.0
purpose: Exportar framework gerado em diferentes formatos (PDF, Slides, Implementação)

workflow-mode: interactive
elicit: true
elicitation-type: guided

prerequisites:
  - Framework completo gerado (via forge-framework)

inputs:
  - name: framework_slug
    type: string
    required: true
    description: "Slug do framework a exportar"
  - name: export_formats
    type: array
    required: true
    description: "Formatos desejados: pdf, slides, implementation, all"

outputs:
  - type: exported_files
    description: "Arquivos exportados nos formatos selecionados"

validation:
  success-criteria:
    - "Todos os formatos solicitados gerados"
    - "Arquivos válidos e bem formatados"

user-confirmation-required: false
---

# Exportar Framework Narrativo (ATHENAS)

## Purpose

Exporta framework completo em formatos prontos para uso:
- **PDF Completo:** Framework inteiro em documento profissional
- **Slide Deck:** Apresentação do framework (Pitch/Treinamento)
- **Guia de Implementação:** Passo-a-passo prático
- **Checklist de Validação:** Ferramenta de audit interno

---

## Execution Flow

```
START → Select Framework → Select Formats → Generate Exports → Validate → Report → END
```

---

## Step 1: Selecionar Framework

**USE AskUserQuestion** se framework não especificado:

```yaml
AskUserQuestion:
  questions:
    - question: "Qual framework você quer exportar?"
      header: "Seleção de Framework"
      multiSelect: false
      options:
        - label: "Último framework gerado"
          description: "Exportar framework mais recente"
        - label: "Escolher da lista"
          description: "Ver todos frameworks disponíveis"
        - label: "Especificar slug"
          description: "Digite slug do framework"
```

Se "Escolher da lista", listar frameworks:

```bash
# Glob para encontrar frameworks
ls -1 outputs/frameworks/*/manifest.yaml
```

Apresentar lista:

```yaml
frameworks_disponiveis:
  - slug: "[slug-1]"
    nome: "[Nome 1]"
    arquetipo: "[Arquétipo]"
    data: "[Data]"

  - slug: "[slug-2]"
    nome: "[Nome 2]"
    arquetipo: "[Arquétipo]"
    data: "[Data]"
```

---

## Step 2: Selecionar Formatos

**USE AskUserQuestion:**

```yaml
AskUserQuestion:
  questions:
    - question: "Quais formatos você quer exportar?"
      header: "Formatos de Export"
      multiSelect: true
      options:
        - label: "PDF Completo"
          description: "Framework inteiro formatado profissionalmente"
        - label: "Slide Deck"
          description: "Apresentação para pitch ou treinamento"
        - label: "Guia de Implementação"
          description: "Passo-a-passo prático de como usar"
        - label: "Checklist de Validação"
          description: "Ferramenta de audit para uso contínuo"
        - label: "Todos os formatos"
          description: "Exportar tudo de uma vez"
```

---

## Step 3: Gerar Exports

### Export 1: PDF Completo

**Estrutura do PDF:**

```markdown
# [NOME DO FRAMEWORK]

## Sumário Executivo

- **Arquétipo:** [Arquétipo]
- **Eixo Narrativo:** [Reenquadramento]
- **Score de Qualidade:** [X%]
- **Data de Criação:** [Data]

---

## Identidade Narrativa

### Reenquadramento Central
[Eixo narrativo completo]

### Promessa Evolutiva
**Não é sobre:** [X]
**É sobre:** [Y]

### Mundo Simbólico
[Descrição do universo narrativo]

### Conflito Arquetípico
[Tensão principal]

---

## Físicas Narrativas

### Física 1: [Nome]
**Enunciado:** [Descrição]

**Por que é contra-intuitivo:**
[Explicação]

**Aplicação Prática:**
- [Como manifestar na oferta]
- [Exemplos concretos]

**Anti-Pattern:**
[O que NÃO fazer]

---

[Repetir para cada física]

---

## Jornada Transformacional

### Estrutura: [3 Atos | 4 Fases | 5 Estágios]

### [Ato/Fase 1]: [Nome]

**Objetivo:**
[O que acontece aqui]

**Físicas Ativas:**
- [Física X]
- [Física Y]

**Estado do Protagonista:**
- **Interno:** [Estado mental/emocional]
- **Externo:** [Situação concreta]

**Conteúdo Sugerido:**

*Pré-venda:*
- [Tipo de conteúdo 1]
- [Tipo de conteúdo 2]

*Pós-venda:*
- [Módulo/Aula sugerida]
- [Transformação esperada]

---

[Repetir para cada ato/fase]

---

## Aplicação Prática

### Conteúdo Pré-Venda

**VSL/Webinar:**
- Hook: [Baseado em física X]
- Story: [Jornada resumida]
- Offer: [Promessa evolutiva]

**Conteúdo Orgânico:**
- Posts: [Temas baseados em físicas]
- Stories: [Touchpoints de jornada]

### Conteúdo Pós-Venda

**Currículo Sugerido:**

| Módulo | Física Base | Transformação Esperada |
|--------|-------------|------------------------|
| Módulo 1 | [Física X] | [Micro-transformação] |
| Módulo 2 | [Física Y] | [Micro-transformação] |

### Linguagem de Marca

**Vocabulário-Chave:**
[Termos específicos do framework]

**Metáforas:**
[Metáforas do mundo simbólico]

**Tom de Voz:**
[Características do tom]

---

## Audit de Qualidade

### Rubrica (9 Critérios)

| Critério | Score | Observação |
|----------|-------|------------|
| Coerência Arquetípica | [X/5] | [Nota] |
| Físicas Contra-Intuitivas | [X/5] | [Nota] |
| Progressão Lógica | [X/5] | [Nota] |
| Aplicabilidade Comercial | [X/5] | [Nota] |
| Diferenciação | [X/5] | [Nota] |
| Profundidade Transformacional | [X/5] | [Nota] |
| Clareza Comunicacional | [X/5] | [Nota] |
| Escalabilidade | [X/5] | [Nota] |
| Memorabilidade | [X/5] | [Nota] |
| **TOTAL** | **[X/45]** | **[Y%]** |

### Stress Tests

| Test | Resultado |
|------|-----------|
| Pitch 30s | [PASS/FAIL] |
| Diferenciação | [PASS/FAIL] |
| Aplicação Imediata | [PASS/FAIL] |
| Escala Audiência | [PASS/FAIL] |

---

## Próximos Passos

1. [Recomendação de implementação 1]
2. [Recomendação de implementação 2]
3. [Recomendação de implementação 3]

---

**Framework gerado por ATHENAS v1.0.0**
**Data:** [ISO timestamp]
```

**Output:** `outputs/frameworks/{slug}/framework-completo.pdf`

---

### Export 2: Slide Deck

**Estrutura da Apresentação:**

```yaml
slide_deck:
  formato: "Reveal.js ou PDF de slides"

  slides:
    - numero: 1
      tipo: "Título"
      conteudo: |
        # [NOME DO FRAMEWORK]
        [Tagline baseado em promessa evolutiva]

    - numero: 2
      tipo: "Problema"
      conteudo: |
        ## O Que Todo Mundo Pensa
        [Pensamento comum do mercado]

        ## A Verdade
        [Inversão / Reenquadramento]

    - numero: 3
      tipo: "Arquétipo"
      conteudo: |
        ## Você Não Precisa de [Categoria]
        ## Você Precisa de [Transformação]

        *Arquétipo: [Nome]*

    - numero: 4-N
      tipo: "Física por Física"
      conteudo: |
        ## Física [N]: [Nome]
        [Enunciado]

        **Contra-Intuitivo:**
        [Por que inverte senso comum]

        **Na Prática:**
        [Exemplo visual/concreto]

    - numero: N+1
      tipo: "Jornada"
      conteudo: |
        ## Sua Jornada em [N] Fases

        [Diagrama visual de jornada]

        De [Estado Inicial] → Para [Estado Final]

    - numero: N+2
      tipo: "Aplicação"
      conteudo: |
        ## Como Implementar

        - Passo 1: [Ação]
        - Passo 2: [Ação]
        - Passo 3: [Ação]

    - numero: FINAL
      tipo: "CTA"
      conteudo: |
        ## Próximo Passo

        [Chamada para ação baseada no contexto]
```

**Output:** `outputs/frameworks/{slug}/apresentacao-framework.pdf`

---

### Export 3: Guia de Implementação

**Estrutura do Guia:**

```markdown
# GUIA DE IMPLEMENTAÇÃO: [FRAMEWORK]

## Objetivo deste Guia

Este guia traduz o framework narrativo em ações práticas para implementação no seu negócio.

---

## FASE 1: Preparação (Semana 1)

### Objetivo
Alinhar equipe e definir aplicação do framework.

### Ações

#### 1.1 Apresentar Framework para Equipe
- [ ] Realizar workshop de apresentação (usar slide deck)
- [ ] Garantir que todos entendem eixo narrativo
- [ ] Alinhar vocabulário e metáforas

**Recurso:** `apresentacao-framework.pdf`

#### 1.2 Mapear Pontos de Aplicação
- [ ] Listar todos touchpoints atuais (VSL, emails, posts, etc)
- [ ] Identificar onde cada física se aplica
- [ ] Priorizar quick wins

**Template:** Planilha de mapeamento de touchpoints

#### 1.3 Definir Métricas de Sucesso
- [ ] Definir como medir impacto narrativo
- [ ] Estabelecer baseline atual
- [ ] Definir targets (conversão, engajamento, etc)

---

## FASE 2: Implementação Pré-Venda (Semanas 2-4)

### Objetivo
Aplicar framework em conteúdo de marketing e aquisição.

### Ações

#### 2.1 Reescrever VSL/Webinar
- [ ] Aplicar estrutura de jornada em pitch
- [ ] Usar físicas como ganchos principais
- [ ] Testar reenquadramento como hook

**Checklist VSL:**
- [ ] Hook usa inversão/reenquadramento?
- [ ] Story segue estrutura de jornada?
- [ ] Físicas são apresentadas como revelações?
- [ ] CTA conecta com transformação, não função?

#### 2.2 Criar Conteúdo Orgânico
- [ ] Criar série de posts (1 post por física)
- [ ] Desenvolver stories aplicando vocabulário
- [ ] Criar lead magnet baseado em física principal

**Template:** Calendário de conteúdo com físicas

#### 2.3 Testar Mensagens
- [ ] A/B test: mensagem antiga vs framework
- [ ] Coletar feedback qualitativo
- [ ] Ajustar linguagem baseado em resposta

---

## FASE 3: Implementação Pós-Venda (Semanas 5-8)

### Objetivo
Aplicar framework em produto/serviço entregue.

### Ações

#### 3.1 Reestruturar Currículo (se aplicável)
- [ ] Mapear módulos atuais para físicas
- [ ] Reorganizar sequência seguindo jornada
- [ ] Renomear módulos com linguagem do framework

**Matriz:** Módulo → Física → Transformação Esperada

#### 3.2 Criar Materiais de Suporte
- [ ] Workbooks aplicando físicas
- [ ] Templates usando linguagem do framework
- [ ] Materiais visuais com identidade narrativa

#### 3.3 Treinar Time de Entrega
- [ ] Onboarding com framework
- [ ] Scripts de atendimento usando linguagem
- [ ] Case studies mostrando jornada completa

---

## FASE 4: Otimização (Semanas 9-12)

### Objetivo
Refinar aplicação baseado em dados e feedback.

### Ações

#### 4.1 Análise de Resultados
- [ ] Comparar métricas antes/depois
- [ ] Coletar testimonials usando linguagem do framework
- [ ] Identificar físicas com mais ressonância

#### 4.2 Iteração
- [ ] Ajustar físicas que não ressoam
- [ ] Amplificar elementos que funcionam
- [ ] Testar variações de aplicação

#### 4.3 Documentação
- [ ] Criar playbook interno
- [ ] Documentar learnings e best practices
- [ ] Atualizar assets baseado em insights

---

## CHECKLIST MASTER

### Pré-Venda
- [ ] VSL/Webinar usa framework
- [ ] Landing page aplica reenquadramento
- [ ] Emails usam linguagem e metáforas
- [ ] Ads testam físicas como hooks
- [ ] Conteúdo orgânico cobre todas físicas

### Pós-Venda
- [ ] Currículo alinhado com jornada
- [ ] Materiais usam vocabulário consistente
- [ ] Onboarding apresenta framework
- [ ] Suporte usa linguagem do framework
- [ ] Case studies seguem arco transformacional

### Equipe
- [ ] Todos entendem framework
- [ ] Vocabulário é usado consistentemente
- [ ] Decisões são filtradas por framework
- [ ] Novos conteúdos passam por checklist narrativo

---

## Troubleshooting

### "Framework não está ressoando com audiência"
**Diagnóstico:** Pode ser gap entre framework e realidade de mercado.
**Solução:** Rodar diagnóstico novamente, considerar ajuste de arquétipo ou físicas.

### "Equipe não está aplicando consistentemente"
**Diagnóstico:** Falta de clareza ou buy-in.
**Solução:** Mais treinamento, criar templates prontos, gamificar uso.

### "Resultados não melhoraram"
**Diagnóstico:** Framework pode estar certo mas aplicação errada.
**Solução:** Audit de implementação, identificar onde framework foi diluído.

---

## Recursos Complementares

- `framework-completo.pdf` - Referência completa
- `apresentacao-framework.pdf` - Para treinamentos
- `checklist-validacao.md` - Para audit contínuo

---

**Guia gerado por ATHENAS v1.0.0**
```

**Output:** `outputs/frameworks/{slug}/guia-implementacao.md`

---

### Export 4: Checklist de Validação

```markdown
# CHECKLIST DE VALIDAÇÃO: [FRAMEWORK]

Use este checklist para validar se conteúdo/produto está alinhado com framework.

---

## SEÇÃO 1: Identidade Narrativa

### Reenquadramento
- [ ] Conteúdo apresenta inversão de senso comum?
- [ ] Reenquadramento está claro em primeiros 30s/linhas?
- [ ] Diferenciação vs mercado é óbvia?

### Arquétipo
- [ ] Tom de voz é consistente com [ARQUÉTIPO]?
- [ ] Conflito central está presente?
- [ ] Energia dominante permeia conteúdo?

### Mundo Simbólico
- [ ] Vocabulário do framework é usado?
- [ ] Metáforas são consistentes?
- [ ] Linguagem cria imersão no mundo narrativo?

**Score Seção 1:** [___ / 9]

---

## SEÇÃO 2: Físicas Narrativas

### Física 1: [Nome]
- [ ] Física é mencionada ou aplicada?
- [ ] Contra-intuitividade é clara?
- [ ] Aplicação prática é mostrada?

### Física 2: [Nome]
- [ ] Física é mencionada ou aplicada?
- [ ] Contra-intuitividade é clara?
- [ ] Aplicação prática é mostrada?

[Repetir para cada física]

**Score Seção 2:** [___ / (N_físicas * 3)]

---

## SEÇÃO 3: Jornada Transformacional

### Estrutura
- [ ] Conteúdo segue estrutura de jornada?
- [ ] Progressão lógica está clara?
- [ ] Fases são identificáveis?

### Transformação
- [ ] Estado inicial é mostrado?
- [ ] Estado final é prometido/mostrado?
- [ ] Gap entre estados é explorado?

### Touchpoints
- [ ] Conteúdo está no lugar certo da jornada?
- [ ] Transformação esperada é apropriada para fase?

**Score Seção 3:** [___ / 9]

---

## SEÇÃO 4: Aplicação Prática

### Clareza
- [ ] Leigo entenderia o conteúdo?
- [ ] Jargão é evitado ou explicado?
- [ ] Exemplos concretos são usados?

### Acionabilidade
- [ ] Há próximo passo claro?
- [ ] Ação é específica e executável?
- [ ] Timing é apropriado?

### Memorabilidade
- [ ] Há elementos memoráveis (metáfora, frase, visual)?
- [ ] Mensagem principal é clara?
- [ ] Conteúdo é compartilhável?

**Score Seção 4:** [___ / 9]

---

## SCORE TOTAL

- Seção 1 (Identidade): [___ / 9]
- Seção 2 (Físicas): [___ / ___]
- Seção 3 (Jornada): [___ / 9]
- Seção 4 (Aplicação): [___ / 9]

**TOTAL:** [___ / ___] = [___%]

**Rating:**
- 90-100%: EXCELENTE - Totalmente alinhado
- 80-89%: BOM - Bem alinhado, pequenos ajustes
- 70-79%: MÉDIO - Alinhado mas com gaps visíveis
- 60-69%: FRACO - Precisa revisão significativa
- <60%: CRÍTICO - Fora do framework, refazer

---

## AÇÕES CORRETIVAS

Se score < 80%, identificar seções com score baixo e aplicar correções:

### Se Seção 1 baixa:
- Reforçar reenquadramento no início
- Ajustar tom para arquétipo
- Intensificar uso de vocabulário específico

### Se Seção 2 baixa:
- Incluir menção explícita às físicas
- Adicionar exemplos de aplicação
- Destacar contra-intuitividade

### Se Seção 3 baixa:
- Clarificar onde conteúdo está na jornada
- Mostrar transformação esperada
- Conectar com fases anteriores/posteriores

### Se Seção 4 baixa:
- Simplificar linguagem
- Adicionar CTAs específicos
- Criar elementos mais memoráveis

---

**Checklist gerado por ATHENAS v1.0.0**
**Framework:** [Nome]
**Versão:** 1.0.0
```

**Output:** `outputs/frameworks/{slug}/checklist-validacao.md`

---

## Step 4: Validar Exports

```yaml
validation:
  por_formato:
    pdf_completo:
      existe: "[Sim|Não]"
      tamanho: "[X KB]"
      paginas: "[N páginas]"
      status: "[OK|ERROR]"

    slide_deck:
      existe: "[Sim|Não]"
      tamanho: "[X KB]"
      slides: "[N slides]"
      status: "[OK|ERROR]"

    guia_implementacao:
      existe: "[Sim|Não]"
      tamanho: "[X KB]"
      secoes: "[N seções]"
      status: "[OK|ERROR]"

    checklist:
      existe: "[Sim|Não]"
      tamanho: "[X KB]"
      items: "[N items]"
      status: "[OK|ERROR]"

  resultado_geral: "[TODOS_OK|ALGUNS_FALHARAM|TODOS_FALHARAM]"
```

---

## Step 5: Relatório de Export

```markdown
# RELATÓRIO DE EXPORT

## Framework
**Nome:** [Nome]
**Slug:** [slug]

---

## Formatos Exportados

✅ **PDF Completo**
- Arquivo: `framework-completo.pdf`
- Tamanho: [X KB]
- Páginas: [N]
- Localização: `outputs/frameworks/{slug}/`

✅ **Slide Deck**
- Arquivo: `apresentacao-framework.pdf`
- Tamanho: [X KB]
- Slides: [N]
- Localização: `outputs/frameworks/{slug}/`

✅ **Guia de Implementação**
- Arquivo: `guia-implementacao.md`
- Tamanho: [X KB]
- Seções: [N]
- Localização: `outputs/frameworks/{slug}/`

✅ **Checklist de Validação**
- Arquivo: `checklist-validacao.md`
- Tamanho: [X KB]
- Items: [N]
- Localização: `outputs/frameworks/{slug}/`

---

## Próximos Passos

1. **Revisar exports** - Abrir cada arquivo e validar formatação
2. **Compartilhar com equipe** - Usar slide deck para apresentação
3. **Iniciar implementação** - Seguir guia de implementação
4. **Validar continuamente** - Usar checklist em novos conteúdos

---

**Export realizado em:** [ISO timestamp]
**ATHENAS v1.0.0**
```

---

## Quick Reference

```
/ATHENAS:tasks:export-framework {slug}

Exports disponíveis:
- PDF Completo (framework inteiro)
- Slide Deck (apresentação)
- Guia de Implementação (how-to prático)
- Checklist de Validação (ferramenta de audit)
```

**Time estimate:** 5-10 minutes
**Outputs:** 4 formatos prontos para uso

---

**ATHENAS v1.0.0** | Framework Export Task
**Formats:** PDF, Slides, Guide, Checklist
**Use case:** Finalizar framework para implementação e compartilhamento
