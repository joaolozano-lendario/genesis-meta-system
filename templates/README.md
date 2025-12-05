# GENESIS Templates

Templates de output para geracao de sistemas Claude Code Native.

## Estrutura

```
templates/
├── README.md                     # Este arquivo
└── system-output/                # Templates de arquivos do sistema gerado
    ├── claude-md-template.md     # Template do CLAUDE.md
    ├── agent-template.md         # Template de agents
    ├── task-template.md          # Template de tasks
    ├── workflow-template.yaml    # Template de workflows
    ├── config-template.yaml      # Template de configuracao
    └── settings-template.json    # Template de permissoes
```

## Sistema de Interpolacao

Todos os templates usam o sistema de interpolacao GENESIS:

| Sintaxe | Funcao | Exemplo |
|---------|--------|---------|
| `{{VAR}}` | Variavel simples | `{{SYSTEM_NAME}}` |
| `{{#IF_VAR}}...{{/IF_VAR}}` | Condicional | `{{#IF_DEPS}}...{{/IF_DEPS}}` |
| `{{#EACH_ARR}}...{{/EACH_ARR}}` | Loop | `{{#EACH_AGENTS}}...{{/EACH_AGENTS}}` |
| `{{ITEM}}` | Item atual (em loop) | Dentro de EACH |
| `{{INDEX}}` | Indice (em loop) | Dentro de EACH |
| `\{{VAR}}` | Escape (literal) | Resultado: `{{VAR}}` |

## Templates Disponiveis

### 1. claude-md-template.md

**Proposito:** Gerar o arquivo CLAUDE.md do sistema.

**Variaveis Requeridas:**
- `SYSTEM_NAME` - Nome do sistema
- `SYSTEM_SLUG` - Slug kebab-case
- `SYSTEM_TAGLINE` - Descricao curta
- `SYSTEM_DESCRIPTION` - Descricao completa
- `DOMAIN_TYPE` - Tipo de dominio
- `SLASH_PREFIX` - Prefixo dos slash commands

**Secoes Geradas:**
- Overview
- Agent System
- Working with User
- Technical Philosophy
- Anti-Patterns
- Framework Structure
- Development Methodology
- Elicitation Protocol
- Checkpoint Protocol
- Quality Validation

---

### 2. agent-template.md

**Proposito:** Gerar arquivos de definicao de agents.

**Variaveis Requeridas:**
- `AGENT_NAME` - Nome do agent
- `AGENT_ID` - ID kebab-case
- `AGENT_TITLE` - Titulo/papel
- `PERSONA_ROLE` - Papel profissional
- `PERSONA_STYLE` - Estilo comunicacao
- `CORE_PRINCIPLES` - Lista de principios

**Caracteristicas:**
- IDE-FILE-RESOLUTION protocol
- Embedded YAML (nao frontmatter)
- Activation instructions
- Commands registry
- Dependencies mapping

---

### 3. task-template.md

**Proposito:** Gerar arquivos de tasks executaveis.

**Variaveis Requeridas:**
- `TASK_ID` - ID unico
- `TASK_NAME` - Nome legivel
- `TASK_PURPOSE` - Proposito
- `WORKFLOW_MODE` - interactive | batch | query
- `ELICIT` - true | false
- `INPUTS` - Lista de inputs
- `OUTPUTS` - Lista de outputs
- `SUCCESS_CRITERIA` - Criterios de sucesso

**Caracteristicas:**
- Frontmatter YAML completo
- Elicitation section
- Human checkpoints
- Step-by-step instructions
- Error handling
- Output templates

---

### 4. workflow-template.yaml

**Proposito:** Gerar definicoes de workflows.

**Variaveis Requeridas:**
- `WORKFLOW_ID` - ID unico
- `WORKFLOW_NAME` - Nome
- `WORKFLOW_TYPE` - greenfield | brownfield | hybrid
- `PHASES` - Lista de fases
- `MODES` - Modos de execucao

**Caracteristicas:**
- Phase sequence
- Human checkpoints
- Parallel execution
- Conditional execution
- Loop patterns
- Rollback support
- Quality gates

---

### 5. config-template.yaml

**Proposito:** Gerar configuracao do sistema.

**Variaveis Requeridas:**
- `SYSTEM_NAME`, `SYSTEM_SLUG`, `SYSTEM_VERSION`
- `SLASH_PREFIX`
- `AGENTS` - Registry de agents
- `WORKFLOWS` - Configuracao de workflows
- `PERMISSIONS` - Permissoes de tools

**Caracteristicas:**
- Paths configuration
- Slash commands registry
- Agent registry
- Knowledge base config
- Elicitation config
- Hooks config
- Quality thresholds

---

### 6. settings-template.json

**Proposito:** Gerar settings.local.json para Claude Code.

**Variaveis Requeridas:**
- `ALLOWED_PERMISSIONS` - Lista de tools permitidos
- `DENIED_PERMISSIONS` - Lista de tools negados
- `ASK_PERMISSIONS` - Lista de tools que pedem confirmacao
- `MCP_SERVERS` - Servidores MCP habilitados

**Caracteristicas:**
- Wildcard patterns (Tool:*)
- Domain filtering (WebFetch(domain:X))
- MCP server enablement

---

## Como Usar

1. **Carregar template:**
   ```python
   template = load_template("templates/system-output/claude-md-template.md")
   ```

2. **Preparar contexto:**
   ```python
   context = {
       "SYSTEM_NAME": "MeuSistema",
       "SYSTEM_SLUG": "meu-sistema",
       "AGENTS": [...],
       # ...
   }
   ```

3. **Renderizar:**
   ```python
   output = render_template(template, context)
   ```

4. **Salvar:**
   ```python
   write_file(f"expansion-packs/{slug}/CLAUDE.md", output)
   ```

---

## Validacao

Apos renderizar um template, validar:

- [ ] YAML e valido (para .yaml)
- [ ] JSON e valido (para .json)
- [ ] Nao ha placeholders restantes (`{{.*}}`)
- [ ] Todas as referencias existem
- [ ] Estrutura segue taxonomia GENESIS

---

*Templates v1.0.0 - GENESIS Meta-System*
