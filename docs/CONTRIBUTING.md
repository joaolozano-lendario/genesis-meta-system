# Contributing to GENESIS

> Como contribuir para o desenvolvimento do GENESIS.

---

## Bem-vindo!

GENESIS e um projeto aberto a contribuicoes. Este guia explica como participar.

---

## Tipos de Contribuicao

### 1. Reportar Bugs
- Use issues com label `bug`
- Inclua: passos para reproduzir, resultado esperado vs. atual, logs

### 2. Sugerir Features
- Use issues com label `enhancement`
- Descreva: problema que resolve, solucao proposta, alternativas consideradas

### 3. Melhorar Documentacao
- Corrigir erros
- Adicionar exemplos
- Clarificar secoes confusas

### 4. Contribuir Codigo
- Novas tasks
- Novos agents
- Melhorias no pipeline
- Testes

---

## Processo de Contribuicao

### 1. Fork e Clone

```bash
# Fork no GitHub
# Clone seu fork
git clone https://github.com/SEU_USER/mmos.git
cd mmos
```

### 2. Criar Branch

```bash
# Branch a partir de main ou branch de desenvolvimento
git checkout -b feature/minha-contribuicao
```

### 3. Fazer Mudancas

Siga as diretrizes abaixo.

### 4. Commit

```bash
git add .
git commit -m "feat(genesis): descricao clara da mudanca"
```

### 5. Push e PR

```bash
git push origin feature/minha-contribuicao
# Abrir Pull Request no GitHub
```

---

## Diretrizes de Codigo

### Estrutura de Arquivos

```yaml
# Tasks seguem template padrao
# Ver: templates/system-output/task-template.md

# Exemplo de task bem estruturada:
---
id: minha-task
name: "Minha Task"
phase: "07-generate"
description: "O que esta task faz"
agent: component-generator
inputs:
  - name: input1
    type: yaml
    source: "fase/anterior"
outputs:
  - name: output1
    type: file
    path: "caminho/para/output"
---

# Corpo da task em Markdown
```

### Convencoes de Nomes

| Componente | Convencao | Exemplo |
|------------|-----------|---------|
| Tasks | kebab-case | `generate-agents.md` |
| Agents | kebab-case | `domain-analyst.md` |
| Diretorios | kebab-case | `07-generate/` |
| YAML keys | snake_case | `domain_type` |
| Variaveis | snake_case | `output_path` |

### Formato de Commits

Seguimos Conventional Commits:

```
<type>(<scope>): <description>

[optional body]

[optional footer]
```

**Types:**
- `feat` - Nova feature
- `fix` - Bug fix
- `docs` - Documentacao
- `refactor` - Refatoracao
- `test` - Testes
- `chore` - Manutencao

**Scope:** `genesis`, `agents`, `tasks`, `docs`, etc.

**Exemplos:**
```
feat(genesis): add new domain type ANALYTICAL
fix(tasks): correct output path in generate-agents
docs(readme): add quick start section
```

---

## Padrao de Qualidade

### Checklist antes de PR

- [ ] Codigo segue convencoes existentes
- [ ] Tasks tem YAML frontmatter completo
- [ ] Documentacao atualizada se necessario
- [ ] Nao quebra funcionalidade existente
- [ ] Testado localmente

### Criterios de Aceite

1. **Completude** - Contribuicao esta completa
2. **Consistencia** - Segue padroes existentes
3. **Clareza** - Codigo/docs sao claros
4. **Principios** - Segue P1-P20

---

## Desenvolvimento Local

### Setup

```bash
# 1. Clone
git clone https://github.com/SEU_USER/mmos.git

# 2. Navegue ao GENESIS
cd expansion-packs/meta-sistema

# 3. Leia estado atual
# Abra STATE.yaml para entender contexto
```

### Testar Mudancas

```bash
# Validar sistema
/GENESIS:tasks:validate-system

# Testar geracao (se aplicavel)
/GENESIS:tasks:generate-system
```

### Estrutura para Desenvolvimento

```
expansion-packs/meta-sistema/
├── STATE.yaml          # Ler primeiro
├── CLAUDE.md           # Instrucoes
├── BACKLOG/            # Work items
│   └── epic-*.md       # Epics atuais
├── agents/             # Modificar agents
├── tasks/              # Modificar tasks
├── knowledge/          # Adicionar conhecimento
└── docs/               # Documentacao
```

---

## Adicionar Novos Componentes

### Nova Task

1. Identificar fase correta (`00-interpret` a `08-validate`)
2. Criar arquivo em `tasks/{fase}/`
3. Usar template padrao
4. Definir inputs/outputs claros
5. Documentar paralelismo se aplicavel

```markdown
---
id: nova-task
name: "Nova Task"
phase: "07-generate"
description: "Descricao clara"
agent: component-generator
inputs:
  - name: input1
    type: yaml
    source: "anterior"
outputs:
  - name: output1
    type: file
    path: "outputs/"
parallel: true  # Se pode rodar em paralelo
elicit: false   # Se precisa input humano
---

## Objetivo
...

## Procedimento
...

## Outputs
...
```

### Novo Agent

1. Criar arquivo em `agents/`
2. Definir papel, capacidades, restricoes
3. Mapear fases de atuacao

```markdown
---
id: novo-agent
name: "Novo Agent"
type: specialized
description: "O que faz"
---

# @novo-agent

## Papel
...

## Capacidades
...

## Restricoes
...

## Fases de Atuacao
...
```

### Novo Conhecimento

1. Criar arquivo em `knowledge/`
2. Estruturar em YAML
3. Documentar uso

```yaml
# knowledge/novo-conhecimento.yaml
---
metadata:
  name: "Novo Conhecimento"
  version: "1.0"
  purpose: "O que este conhecimento fornece"

content:
  # Estrutura do conhecimento
  ...
```

---

## Code Review

### O que revisamos

1. **Funcionalidade** - Faz o que propoe?
2. **Qualidade** - Codigo limpo e claro?
3. **Consistencia** - Segue padroes?
4. **Testes** - Foi testado?
5. **Documentacao** - Docs atualizados?

### Respondendo a Feedback

- Seja receptivo a sugestoes
- Discuta alternativas construtivamente
- Faca mudancas solicitadas ou explique por que nao

---

## Comunicacao

### Issues

- Use labels apropriadas
- Seja claro e conciso
- Inclua contexto relevante

### Pull Requests

- Descricao clara do que muda
- Referencie issues relacionadas
- Mantenha PRs focados

### Discussoes

- Seja respeitoso
- Foque em fatos e codigo
- Busque consenso

---

## Reconhecimento

Contribuidores sao reconhecidos em:
- CHANGELOG.md (para mudancas significativas)
- README.md (para contribuidores frequentes)

---

## Duvidas?

- Abra uma issue com label `question`
- Revise documentacao existente
- Consulte exemplos em `demos/`

---

*Obrigado por contribuir para GENESIS!*
