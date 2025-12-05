# GENESIS Operations Center

> **Este diretório contém os procedimentos operacionais que garantem que GENESIS gere sistemas state-of-art de forma consistente.**

```
╔══════════════════════════════════════════════════════════════════════════════╗
║                      OPERATIONS CENTER - GENESIS                              ║
╠══════════════════════════════════════════════════════════════════════════════╣
║  SOPs │ Never Forget │ Dependency Map │ Session Logs │ Troubleshooting       ║
╚══════════════════════════════════════════════════════════════════════════════╝
```

---

## Natureza Meta-Sistêmica

GENESIS é um **Sistema Gerador de Sistemas**. Isso significa que:

- SOPs aqui são **meta-SOPs**: procedimentos para GERAR sistemas
- As regras aqui se aplicam ao PROCESSO de geração
- Sistemas gerados terão seus PRÓPRIOS SOPs (derivados dos templates)

```
┌───────────────────────────────────────────────────────────────┐
│                    GENESIS (Meta-Sistema)                     │
│                                                               │
│  ops/SOPs ──▶ Governam o processo de geração                  │
│                                                               │
│      └──▶ Gera ──▶ Sistema Específico                        │
│                        │                                      │
│                        └──▶ ops/SOPs do sistema gerado        │
└───────────────────────────────────────────────────────────────┘
```

---

## Estrutura

```
ops/
├── README.md                      # Você está aqui
│
├── sops/                          # Standard Operating Procedures
│   ├── SOP-001-session-start.md   # Como iniciar sessão GENESIS
│   ├── SOP-002-generate-system.md # Procedimento completo de geração
│   ├── SOP-003-resume-generation.md # Retomar geração interrompida
│   └── SOP-004-troubleshooting.md # Problemas comuns e soluções
│
├── checklists/                    # Quality Gates
│   └── never-forget.md            # CRÍTICO: Regras absolutas
│
├── connections/                   # Mapas de dependências
│   └── file-dependency-map.yaml   # Quem depende de quem
│
└── logs/                          # Session Logs
    └── TEMPLATE-session-log.md    # Template para novos logs
```

---

## Princípios Operacionais

Estes SOPs aplicam rigorosamente os princípios destilados (P1-P20):

| Princípio | Aplicação nos SOPs |
|-----------|-------------------|
| **P2: State-Externalized** | STATE.yaml lido/atualizado sempre |
| **P4: Checkpoints-Strategic** | Gates obrigatórios em cada fase |
| **P13: Structured SOP Sequences** | Outputs estruturados por fase |
| **P18: Elicitation-Non-Negotiable** | Checkpoints nunca pulados |
| **P20: Verify Implementation** | Validação pós-geração obrigatória |

---

## Quick Reference

| Eu quero... | Siga o SOP... |
|-------------|---------------|
| Iniciar sessão de desenvolvimento | `SOP-001-session-start.md` |
| Gerar um novo sistema | `SOP-002-generate-system.md` |
| Retomar geração interrompida | `SOP-003-resume-generation.md` |
| Resolver problemas | `SOP-004-troubleshooting.md` |

---

## Regras de Ouro

> **Nenhuma sessão GENESIS termina sem:**
> 1. ✅ STATE.yaml atualizado com progresso
> 2. ✅ Session Log criado em `ops/logs/`
> 3. ✅ Never Forget checklist revisado
> 4. ✅ Validação de outputs via hooks

---

## Anti-Patterns Operacionais

| Anti-Pattern | Consequência | Prevenção |
|--------------|--------------|-----------|
| Não ler STATE.yaml | Trabalho duplicado ou conflitante | Sempre ler primeiro |
| Pular checkpoints | Sistema gerado incompleto | Checkpoints são obrigatórios |
| Não atualizar STATE | Perda de progresso entre sessões | Atualizar após cada entrega |
| Assumir classificação | Domínio errado → componentes errados | Sempre confirmar com usuário |
| Ignorar validação | Sistema gerado com falhas | Hook post-generate obrigatório |

---

## Relação com Outros Componentes

```yaml
ops/ depende de:
  - STATE.yaml (consciência do sistema)
  - hooks/ (validação automatizada)
  - knowledge/ (padrões para geração)
  - templates/ (formatos de output)

ops/ é usado por:
  - Qualquer sessão de desenvolvimento
  - Pipeline de geração
  - Troubleshooting
```

---

*Operations Center - GENESIS v0.2.0*
*Story 1.4 - SOPs Operacionais*
*Última atualização: 2025-12-04*
