# GENESIS Troubleshooting

> Solucoes para problemas comuns ao usar GENESIS.

---

## Indice

1. [Problemas de Inicializacao](#problemas-de-inicializacao)
2. [Problemas de Geracao](#problemas-de-geracao)
3. [Problemas de Validacao](#problemas-de-validacao)
4. [Problemas de Checkpoints](#problemas-de-checkpoints)
5. [Erros Comuns](#erros-comuns)
6. [Recuperacao](#recuperacao)

---

## Problemas de Inicializacao

### Skill nao carrega

**Sintoma:** `genesis-core skill not found`

**Solucao:**
1. Verificar se o skill existe:
   ```
   Verifique se existe: .claude/skills/genesis-core.md
   ```
2. Verificar permissoes em settings:
   ```json
   // .claude/settings.local.json
   {
     "permissions": {
       "allow": ["Skill(genesis-core)"]
     }
   }
   ```
3. Reiniciar Claude Code

### Comando nao encontrado

**Sintoma:** `/GENESIS:tasks:generate-system` nao reconhecido

**Solucao:**
1. Verificar se comandos existem:
   ```
   Verifique: .claude/commands/GENESIS/tasks/
   ```
2. Verificar sintaxe (usar `:` nao `/`)
3. Verificar se esta no diretorio correto

---

## Problemas de Geracao

### Geracao para no meio

**Sintoma:** Pipeline interrompe sem erro claro

**Solucoes:**

1. **Verificar checkpoint pendente:**
   ```
   /GENESIS:tasks:check-status
   ```
   Se houver checkpoint pendente, responda para continuar.

2. **Retomar geracao:**
   ```
   /GENESIS:tasks:resume-generation
   ```

3. **Verificar estado:**
   ```
   Leia: outputs/{sistema}/genesis-state.yaml
   ```

### Brief rejeitado

**Sintoma:** `Brief insuficiente para geracao`

**Solucao:** Melhorar o domain brief:

```yaml
# Minimo necessario:
name: "Nome do Sistema"
description: "Descricao clara"
core_transformation: "De X para Y"
key_capabilities:
  - Capacidade 1
  - Capacidade 2
  - Capacidade 3
```

**Checklist de brief:**
- [ ] Nome claro e unico
- [ ] Descricao em 1-2 frases
- [ ] Transformacao explicita (de/para)
- [ ] Minimo 3 capacidades
- [ ] Usuario alvo identificado

### Classificacao errada

**Sintoma:** Sistema classificado como tipo errado

**Solucao:**
1. No checkpoint G1, selecione `NO-GO`
2. Forneca hint de tipo:
   ```yaml
   domain_type_hint: "CREATIVE"  # Tipo desejado
   ```
3. Explique por que o tipo sugerido esta errado

### Arquivos nao gerados

**Sintoma:** Alguns arquivos esperados nao foram criados

**Solucao:**
1. Verificar log de geracao:
   ```
   Leia: outputs/{sistema}/genesis-log.md
   ```
2. Validar sistema:
   ```
   /GENESIS:tasks:validate-system
   ```
3. Verificar erros de escrita

---

## Problemas de Validacao

### Score baixo

**Sintoma:** Score abaixo de 89%

**Diagnostico:**
```
/GENESIS:tasks:validate-system
```

**Solucoes por metrica:**

| Metrica | Problema | Solucao |
|---------|----------|---------|
| Completeness < 95% | Arquivos faltando | Regenerar componentes faltantes |
| Consistency < 100% | Referencias quebradas | Corrigir referencias entre arquivos |
| Principles < 90% | Violacoes de principios | Revisar tasks e workflows |

### Referencias quebradas

**Sintoma:** `Reference to non-existent component`

**Solucao:**
1. Identificar referencias quebradas no log
2. Opcoes:
   - Criar componente faltante
   - Remover referencia invalida
   - Atualizar referencia para componente correto

### YAML invalido

**Sintoma:** `YAML parse error`

**Solucao:**
1. Validar YAML:
   ```yaml
   # Erros comuns:
   - Indentacao inconsistente
   - Aspas nao fechadas
   - Caracteres especiais nao escapados
   ```
2. Usar validador online ou:
   ```bash
   python -c "import yaml; yaml.safe_load(open('arquivo.yaml'))"
   ```

---

## Problemas de Checkpoints

### Checkpoint travado

**Sintoma:** Sistema esperando resposta que ja foi dada

**Solucao:**
1. Verificar estado:
   ```
   /GENESIS:tasks:check-status
   ```
2. Se checkpoint ainda pendente, responder novamente
3. Se sistema travou, forcar reset:
   ```
   /GENESIS:tasks:abort-generation
   /GENESIS:tasks:generate-system
   ```

### Checkpoint pulado

**Sintoma:** Sistema prosseguiu sem aprovacao

**Impacto:** GENESIS nunca pula checkpoints. Se isso ocorreu:
1. Verificar se resposta foi interpretada como aprovacao
2. Se sistema gerado esta errado, regenerar:
   ```
   /GENESIS:tasks:generate-system
   ```

### Timeout em checkpoint

**Sintoma:** `Checkpoint timeout after X minutes`

**Solucao:**
1. Retomar geracao:
   ```
   /GENESIS:tasks:resume-generation
   ```
2. Sistema retomara do ultimo checkpoint

---

## Erros Comuns

### `STATE.yaml not found`

**Causa:** Arquivo de estado nao existe ou caminho errado

**Solucao:**
```
# Verificar caminho
Leia: expansion-packs/meta-sistema/STATE.yaml

# Se nao existir, criar ou restaurar de backup
```

### `Permission denied`

**Causa:** Sem permissao para criar arquivos

**Solucao:**
1. Verificar permissoes do diretorio
2. Verificar settings.local.json
3. Rodar com permissoes adequadas

### `Output directory exists`

**Causa:** Tentando sobrescrever sistema existente

**Solucao:**
1. Usar nome diferente
2. Ou remover/renomear diretorio existente
3. Ou usar flag de overwrite (se disponivel)

### `Invalid domain type`

**Causa:** Tipo de dominio nao reconhecido

**Tipos validos:**
- COGNITIVE
- TECHNICAL
- CREATIVE
- OPERATIONAL
- HYBRID

---

## Recuperacao

### Backup automatico

GENESIS cria backups em cada checkpoint:
```
outputs/{sistema}/.backups/
├── checkpoint-G0.yaml
├── checkpoint-G1.yaml
├── checkpoint-G2.yaml
└── ...
```

### Restaurar de checkpoint

```
/GENESIS:tasks:resume-generation
# Selecionar checkpoint para restaurar
```

### Reset completo

Se nada funcionar:
```bash
# 1. Abortar geracao atual
/GENESIS:tasks:abort-generation

# 2. Limpar output parcial (se desejar)
# Remover: outputs/{sistema}/

# 3. Reiniciar
/GENESIS:tasks:generate-system
```

---

## Logs e Diagnostico

### Onde encontrar logs

```
outputs/{sistema}/
├── genesis-state.yaml    # Estado atual
├── genesis-log.md        # Log de execucao
└── .backups/             # Backups de checkpoint
```

### Nivel de detalhe

Para mais detalhes, verificar:
1. `genesis-log.md` - Historico de acoes
2. `genesis-state.yaml` - Estado atual
3. Outputs de cada fase em subdiretorios

### Reportar bug

Se encontrar bug, incluir:
1. Domain brief usado
2. Fase onde ocorreu
3. Mensagem de erro completa
4. Conteudo de genesis-log.md

---

## Contato e Suporte

- Ver [FAQ.md](FAQ.md) para perguntas frequentes
- Verificar issues conhecidas no repositorio
- Abrir issue com diagnostico completo

---

*GENESIS Troubleshooting v0.5.0*
