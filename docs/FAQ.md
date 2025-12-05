# GENESIS FAQ

> Perguntas frequentes sobre GENESIS.

---

## Geral

### O que e GENESIS?

GENESIS e um **meta-sistema** que gera sistemas Claude Code Native. Voce descreve o que quer (domain brief), e GENESIS cria um sistema completo com agents, tasks, workflows, e configuracao.

### Por que usar GENESIS em vez de criar manualmente?

1. **Consistencia** - Todos sistemas seguem mesmos principios
2. **Velocidade** - Minutos em vez de horas/dias
3. **Qualidade** - Validacao automatica garante padrao
4. **Completude** - Nenhum componente esquecido

### GENESIS pode gerar qualquer tipo de sistema?

GENESIS suporta 5 tipos de dominio:
- COGNITIVE (processamento de conhecimento)
- TECHNICAL (automacao tecnica)
- CREATIVE (producao de conteudo)
- OPERATIONAL (processos de negocio)
- HYBRID (combinacoes)

Se seu dominio nao se encaixa, GENESIS pode sugerir o tipo mais proximo ou criar um HYBRID.

---

## Uso

### Quanto tempo leva para gerar um sistema?

- **Sistema simples:** 5-10 minutos
- **Sistema medio:** 15-30 minutos
- **Sistema complexo:** 30-60 minutos

O tempo depende de:
- Complexidade do dominio
- Numero de capacidades
- Velocidade de resposta nos checkpoints

### Posso modificar o sistema apos geracao?

Sim, totalmente. O sistema gerado e seu. Voce pode:
- Editar qualquer arquivo
- Adicionar/remover agents
- Modificar tasks e workflows
- Customizar templates

### Preciso responder todos os checkpoints?

Sim. Checkpoints sao obrigatorios e existem para garantir qualidade. Eles previnem:
- Sistemas mal classificados
- Arquiteturas inadequadas
- Retrabalho desnecessario

### Posso pular fases do pipeline?

Nao diretamente. O pipeline foi projetado para ser sequencial. Se voce sabe que quer pular algo, mencione nos checkpoints para ajustar.

---

## Domain Brief

### O que incluir no brief?

**Minimo obrigatorio:**
```yaml
name: "Nome do Sistema"
description: "O que ele faz"
core_transformation: "De X para Y"
key_capabilities:
  - Capacidade 1
  - Capacidade 2
  - Capacidade 3
```

**Recomendado adicionar:**
```yaml
target_users: "Quem usa"
domain_type_hint: "COGNITIVE|TECHNICAL|CREATIVE|OPERATIONAL"
constraints: ["Restricao 1"]
integrations: ["Sistema externo"]
```

### Quao detalhado deve ser o brief?

Equilibrio:
- **Muito curto** = Sistema generico demais
- **Muito longo** = Dificulta interpretacao

**Ideal:** 10-20 linhas YAML com informacoes essenciais.

### Posso mudar o brief depois de iniciar?

Sim, nos checkpoints iniciais (G0, G1, G2). Apos G2 (arquitetura aprovada), mudancas significativas requerem reiniciar.

---

## Checkpoints

### O que significa cada tipo de checkpoint?

| Tipo | Significado | Acao |
|------|-------------|------|
| REVIEW | Verificacao | Aprovar ou pedir ajustes |
| GO/NO-GO | Decisao critica | Prosseguir ou parar |
| APPROVAL | Aprovacao final | Aceitar ou rejeitar |

### E se eu rejeitar um checkpoint?

- **G0-G2:** GENESIS retorna a fase anterior para ajustes
- **G3-G7:** Ajustes pontuais na fase atual
- **G8:** Sistema pode ser rejeitado e partes regeneradas

### Posso voltar atras depois de aprovar?

Ate G7, voce pode pedir para voltar. Apos G8 (aprovacao final), o sistema e considerado completo. Para mudancas, edite manualmente ou regenere.

---

## Tipos de Sistema

### Qual a diferenca entre COGNITIVE e CREATIVE?

**COGNITIVE:**
- Foco em processar/analisar informacao
- Extrair padroes e insights
- Modelar conhecimento
- Output: estruturas de conhecimento

**CREATIVE:**
- Foco em produzir conteudo
- Gerar artefatos criativos
- Escalar producao
- Output: conteudo tangivel

### Quando usar HYBRID?

Use HYBRID quando seu dominio:
- Tem aspectos de 2+ tipos
- Requer capacidades diversas
- E complexo o suficiente para justificar

**Exemplo:** Sistema de consultoria que analisa (COGNITIVE) e produz relatorios (CREATIVE).

### E se GENESIS classificar errado?

No checkpoint G1, voce pode:
1. Rejeitar classificacao (`NO-GO`)
2. Sugerir tipo correto
3. Explicar por que

GENESIS vai reclassificar.

---

## Qualidade

### O que significa score de 89%+?

Score >= 89% indica que o sistema:
- Tem todos componentes necessarios (Completeness >= 95%)
- Nao tem referencias quebradas (Consistency = 100%)
- Segue principios de design (Principles >= 90%)

### Meu sistema teve score baixo. O que fazer?

1. Verificar relatorio de validacao
2. Identificar metrica(s) com problema
3. Corrigir issues especificas:
   - **Completeness:** Adicionar componentes faltantes
   - **Consistency:** Corrigir referencias
   - **Principles:** Revisar design

### GENESIS pode melhorar um sistema existente?

Nao diretamente. GENESIS gera sistemas novos. Para melhorar existente:
1. Use `/GENESIS:tasks:validate-system` para diagnostico
2. Corrija manualmente baseado no relatorio

---

## Tecnico

### Onde ficam os sistemas gerados?

```
outputs/{nome-do-sistema}/
```

### Posso gerar em outro diretorio?

Por padrao, outputs/. Se precisar customizar, ajuste config.yaml ou especifique no brief.

### GENESIS funciona offline?

GENESIS roda no Claude Code, que requer conexao. O sistema gerado e local e funciona offline.

### Qual o tamanho de um sistema gerado?

Varia por complexidade:
- **Simples:** 10-15 arquivos, ~20KB
- **Medio:** 20-40 arquivos, ~50KB
- **Complexo:** 50+ arquivos, ~100KB+

---

## Problemas

### Geracao travou. O que fazer?

1. Verificar status:
   ```
   /GENESIS:tasks:check-status
   ```
2. Se esperando checkpoint, responder
3. Se travado, retomar:
   ```
   /GENESIS:tasks:resume-generation
   ```

### Recebi erro de permissao

Verificar:
1. Permissoes do diretorio
2. settings.local.json tem `Skill(genesis-core)` permitido
3. Nao ha conflito de escrita

### Sistema gerado nao funciona

1. Validar sistema:
   ```
   /GENESIS:tasks:validate-system
   ```
2. Verificar erros no relatorio
3. Corrigir issues identificadas

---

## Melhores Praticas

### Como criar briefs melhores?

1. **Seja especifico** sobre o problema
2. **Foque na transformacao** (de/para)
3. **Liste capacidades concretas** (verbos de acao)
4. **Conheca seu usuario** (quem, como, quando)

### Devo aprovar rapidamente os checkpoints?

Nao. Leia com atencao. Checkpoints existem para pegar problemas cedo. 5 minutos revisando checkpoint economiza horas de retrabalho.

### Quando devo regenerar vs. editar manualmente?

**Regenerar quando:**
- Classificacao estava errada
- Arquitetura precisa mudar
- Muitos arquivos com problema

**Editar quando:**
- Ajuste fino em 1-2 arquivos
- Adicionar capacidade especifica
- Customizar para caso de uso

---

## Mais Informacoes

- [QUICK-START.md](QUICK-START.md) - Comecar rapido
- [USER-GUIDE.md](USER-GUIDE.md) - Guia completo
- [EXAMPLES.md](EXAMPLES.md) - Ver exemplos
- [TROUBLESHOOTING.md](TROUBLESHOOTING.md) - Resolver problemas

---

*GENESIS FAQ v0.5.0*
