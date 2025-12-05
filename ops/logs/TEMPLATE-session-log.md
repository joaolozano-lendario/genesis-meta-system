# Session Log: YYYY-MM-DD - [Slug Descritivo]

> **Template para documentar sessões de desenvolvimento GENESIS**
> Usar quando: modificações significativas, geração de sistemas, troubleshooting

---

## Metadata

| Campo | Valor |
|-------|-------|
| Data | YYYY-MM-DD |
| Duração | ~Xh |
| Foco | [Descrição curta] |
| SOP Seguido | SOP-00X |
| Story/Epic | Story X.X / Epic 0X |

---

## Objetivo

[O que esta sessão pretendia alcançar - 1-2 frases]

---

## Estado Inicial

```yaml
# Snapshot do STATE.yaml no início
current:
  phase: "[phase]"
  milestone: "[milestone]"
  last_action: "[last action]"
scores:
  overall: XX%
```

---

## Ações Realizadas

### 1. [Ação Principal]

```markdown
□ [Subtask 1]
□ [Subtask 2]
□ [Subtask 3]
```

**Output:** [arquivo(s) criado(s)/modificado(s)]

### 2. [Segunda Ação]

```markdown
□ [Subtask 1]
□ [Subtask 2]
```

**Output:** [arquivo(s)]

---

## Arquivos Criados

| Arquivo | Propósito |
|---------|-----------|
| `path/to/file1.md` | [propósito] |
| `path/to/file2.yaml` | [propósito] |

---

## Arquivos Modificados

| Arquivo | Mudança |
|---------|---------|
| `path/to/existing.md` | [o que mudou] |

---

## Conexões Novas

```yaml
# Adicionar a file-dependency-map.yaml
new_file.yaml:
  depends_on:
    - [dependency]
  used_by:
    - [user]
```

---

## Resultado

| Critério | Status |
|----------|--------|
| Objetivo alcançado | ✅ / ⚠️ / ❌ |
| Validação passou | ✅ / ⚠️ / ❌ |
| STATE atualizado | ✅ / ❌ |

---

## Estado Final

```yaml
# Snapshot do STATE.yaml no final
current:
  phase: "[phase]"
  milestone: "[milestone]"
  last_action: "[this session's action]"
scores:
  overall: XX%  # mudança de +Y%
```

---

## Próximos Passos

1. [ ] [Próximo passo 1]
2. [ ] [Próximo passo 2]
3. [ ] [Próximo passo 3]

---

## Riscos Identificados

| Risco | Mitigação |
|-------|-----------|
| [risco] | [como mitigar] |

---

## Lições Aprendidas

- [Insight 1]
- [Insight 2]

---

## Bloqueios (se houver)

- [ ] [Bloqueio e o que precisa para resolver]

---

*Session Log - GENESIS Operations*
*Criado conforme SOP-001*
