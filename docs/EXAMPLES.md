# GENESIS Examples

> Exemplos de sistemas gerados com GENESIS.

---

## Indice

1. [Task Manager (OPERATIONAL)](#exemplo-1-task-manager)
2. [Content Pipeline (CREATIVE)](#exemplo-2-content-pipeline)
3. [Knowledge Extractor (COGNITIVE)](#exemplo-3-knowledge-extractor)
4. [Deploy Automation (TECHNICAL)](#exemplo-4-deploy-automation)
5. [Customer Success (HYBRID)](#exemplo-5-customer-success)

---

## Exemplo 1: Task Manager

**Tipo:** OPERATIONAL

### Domain Brief

```yaml
name: "Team Task Manager"
description: "Sistema de gestao de tarefas para equipes"
core_transformation: "De tarefas desorganizadas para fluxo produtivo"
target_users: "Equipes de 5-20 pessoas"
key_capabilities:
  - Criar e atribuir tarefas
  - Acompanhar progresso
  - Definir prioridades
  - Gerar relatorios de produtividade
```

### Sistema Gerado

```
team-task-manager/
├── CLAUDE.md
├── config.yaml
├── agents/
│   ├── orchestrator.md       # Coordena fluxo
│   ├── task-manager.md       # Gerencia tarefas
│   └── reporter.md           # Gera relatorios
├── tasks/
│   ├── 01-intake/
│   │   └── create-task.md
│   ├── 02-assign/
│   │   └── assign-task.md
│   ├── 03-execute/
│   │   └── update-status.md
│   └── 04-report/
│       └── generate-report.md
└── workflows/
    └── task-lifecycle.yaml
```

### CLAUDE.md Gerado (trecho)

```markdown
# Team Task Manager

Sistema de gestao de tarefas para equipes.

## Transformacao Core
De tarefas desorganizadas para fluxo produtivo.

## Agents
- @task-manager - Gerencia ciclo de vida das tarefas
- @reporter - Gera relatorios e metricas

## Comandos
- /create-task - Criar nova tarefa
- /assign - Atribuir tarefa
- /status - Ver status
- /report - Gerar relatorio
```

---

## Exemplo 2: Content Pipeline

**Tipo:** CREATIVE

### Domain Brief

```yaml
name: "Content Factory"
description: "Pipeline de producao de conteudo em escala"
core_transformation: "De ideias soltas para conteudo publicado"
target_users: "Times de marketing e criadores"
key_capabilities:
  - Brainstorm de ideias
  - Criacao de drafts
  - Revisao e edicao
  - Adaptacao multi-formato
  - Publicacao automatizada
domain_type_hint: "CREATIVE"
```

### Sistema Gerado

```
content-factory/
├── CLAUDE.md
├── config.yaml
├── agents/
│   ├── orchestrator.md       # Coordena pipeline
│   ├── ideator.md            # Gera ideias
│   ├── writer.md             # Cria conteudo
│   ├── editor.md             # Revisa e edita
│   └── publisher.md          # Publica
├── tasks/
│   ├── 01-ideate/
│   │   ├── brainstorm.md
│   │   └── validate-idea.md
│   ├── 02-create/
│   │   ├── write-draft.md
│   │   └── expand-content.md
│   ├── 03-refine/
│   │   ├── edit-content.md
│   │   └── polish.md
│   ├── 04-adapt/
│   │   └── format-multi.md
│   └── 05-publish/
│       └── distribute.md
├── templates/
│   ├── blog-post.md
│   ├── social-post.md
│   └── newsletter.md
└── workflows/
    └── content-pipeline.yaml
```

### Workflow Gerado (trecho)

```yaml
name: content-pipeline
description: Pipeline completo de producao de conteudo

phases:
  - id: ideate
    tasks:
      - brainstorm
      - validate-idea
    gate: REVIEW

  - id: create
    tasks:
      - write-draft
    parallel: false

  - id: refine
    tasks:
      - edit-content
      - polish
    parallel: true

  - id: adapt
    tasks:
      - format-multi

  - id: publish
    tasks:
      - distribute
    gate: APPROVAL
```

---

## Exemplo 3: Knowledge Extractor

**Tipo:** COGNITIVE

### Domain Brief

```yaml
name: "Expert Knowledge Extractor"
description: "Sistema para extrair e estruturar conhecimento de especialistas"
core_transformation: "De expertise tacita para conhecimento explicito e reutilizavel"
target_users: "Consultores, L&D, knowledge managers"
key_capabilities:
  - Conduzir entrevistas estruturadas
  - Extrair padroes de pensamento
  - Mapear frameworks mentais
  - Gerar documentacao de conhecimento
  - Criar materiais de treinamento
domain_type_hint: "COGNITIVE"
```

### Sistema Gerado

```
expert-knowledge-extractor/
├── CLAUDE.md
├── config.yaml
├── agents/
│   ├── orchestrator.md       # Coordena extracao
│   ├── interviewer.md        # Conduz entrevistas
│   ├── analyst.md            # Analisa respostas
│   ├── synthesizer.md        # Sintetiza conhecimento
│   └── documenter.md         # Documenta outputs
├── tasks/
│   ├── 01-prepare/
│   │   ├── define-scope.md
│   │   └── design-questions.md
│   ├── 02-extract/
│   │   ├── conduct-interview.md
│   │   └── capture-insights.md
│   ├── 03-analyze/
│   │   ├── identify-patterns.md
│   │   └── map-frameworks.md
│   ├── 04-synthesize/
│   │   ├── structure-knowledge.md
│   │   └── validate-accuracy.md
│   └── 05-document/
│       ├── create-documentation.md
│       └── generate-training.md
├── knowledge/
│   ├── interview-techniques.yaml
│   ├── pattern-types.yaml
│   └── framework-templates.yaml
└── workflows/
    └── extraction-pipeline.yaml
```

### Agent Gerado (trecho)

```markdown
# @analyst

Agent especializado em analise de conhecimento extraido.

## Papel
Analisar respostas de entrevistas e identificar padroes de pensamento,
frameworks mentais, e estruturas de conhecimento implicitas.

## Capacidades
- Identificar padroes recorrentes em respostas
- Mapear frameworks mentais do especialista
- Detectar lacunas de conhecimento
- Categorizar tipos de expertise

## Inputs Esperados
- Transcricoes de entrevistas
- Notas de observacao
- Contexto do dominio

## Outputs
- Mapa de padroes identificados
- Frameworks mentais estruturados
- Relatorio de analise
```

---

## Exemplo 4: Deploy Automation

**Tipo:** TECHNICAL

### Domain Brief

```yaml
name: "Deploy Automation System"
description: "Sistema de automacao de deploy para aplicacoes web"
core_transformation: "De deploys manuais e arriscados para releases automatizados e confiaveis"
target_users: "DevOps e desenvolvedores"
key_capabilities:
  - Build automatizado
  - Testes pre-deploy
  - Deploy em ambientes (dev, staging, prod)
  - Rollback automatico
  - Notificacoes de status
domain_type_hint: "TECHNICAL"
```

### Sistema Gerado

```
deploy-automation/
├── CLAUDE.md
├── config.yaml
├── agents/
│   ├── orchestrator.md       # Coordena pipeline
│   ├── builder.md            # Executa builds
│   ├── tester.md             # Roda testes
│   ├── deployer.md           # Executa deploys
│   └── monitor.md            # Monitora status
├── tasks/
│   ├── 01-prepare/
│   │   ├── validate-branch.md
│   │   └── check-deps.md
│   ├── 02-build/
│   │   ├── build-app.md
│   │   └── build-assets.md
│   ├── 03-test/
│   │   ├── run-unit-tests.md
│   │   ├── run-integration-tests.md
│   │   └── run-e2e-tests.md
│   ├── 04-deploy/
│   │   ├── deploy-staging.md
│   │   ├── smoke-test.md
│   │   └── deploy-prod.md
│   └── 05-verify/
│       ├── health-check.md
│       └── notify-status.md
├── checklists/
│   ├── pre-deploy.md
│   └── post-deploy.md
└── workflows/
    ├── deploy-staging.yaml
    └── deploy-prod.yaml
```

---

## Exemplo 5: Customer Success

**Tipo:** HYBRID (OPERATIONAL + COGNITIVE)

### Domain Brief

```yaml
name: "Customer Success Hub"
description: "Central de sucesso do cliente com inteligencia proativa"
core_transformation: "De suporte reativo para sucesso proativo e preditivo"
target_users: "Times de Customer Success"
key_capabilities:
  - Monitorar health score de clientes
  - Prever churn com sinais de alerta
  - Automatizar touchpoints personalizados
  - Gerar playbooks de intervencao
  - Analisar padroes de sucesso
domain_type_hint: "HYBRID"
domain_aspects:
  - "OPERATIONAL: gestao de contas e touchpoints"
  - "COGNITIVE: analise de padroes e predicoes"
```

### Sistema Gerado

```
customer-success-hub/
├── CLAUDE.md
├── config.yaml
├── agents/
│   ├── orchestrator.md       # Coordena operacoes
│   ├── health-monitor.md     # Monitora health scores
│   ├── pattern-analyst.md    # Analisa padroes (COGNITIVE)
│   ├── engagement-manager.md # Gerencia touchpoints
│   └── playbook-generator.md # Gera playbooks
├── tasks/
│   ├── 01-monitor/
│   │   ├── collect-signals.md
│   │   └── calculate-health.md
│   ├── 02-analyze/
│   │   ├── detect-patterns.md
│   │   └── predict-churn.md
│   ├── 03-engage/
│   │   ├── trigger-touchpoint.md
│   │   └── personalize-message.md
│   ├── 04-intervene/
│   │   ├── generate-playbook.md
│   │   └── execute-playbook.md
│   └── 05-report/
│       ├── generate-insights.md
│       └── create-dashboard.md
├── knowledge/
│   ├── health-score-model.yaml
│   ├── churn-indicators.yaml
│   └── success-patterns.yaml
└── workflows/
    ├── daily-monitoring.yaml
    └── intervention-flow.yaml
```

---

## Criando seu Proprio Exemplo

1. **Copie um brief similar** ao seu dominio
2. **Ajuste** para suas necessidades
3. **Execute** `/GENESIS:tasks:generate-system`
4. **Itere** nos checkpoints

---

## Ver Demos Funcionais

Demos completos com sistemas gerados estao em:

```
expansion-packs/meta-sistema/demos/
├── demo-01-growth-os/
└── demo-02-content-system/
```

Cada demo inclui:
- Domain brief original
- Sistema completo gerado
- Documentacao do resultado

---

*Mais exemplos serao adicionados conforme sistemas sao gerados.*
