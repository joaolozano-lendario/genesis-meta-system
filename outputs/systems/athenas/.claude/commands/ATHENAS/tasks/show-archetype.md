---
task-id: show-archetype
name: Mostrar Detalhes de Arquétipo Específico
agent: athenas-orchestrator
version: 1.0.0
purpose: Visualização detalhada de um arquétipo com físicas, fases, anti-patterns e exemplos

workflow-mode: interactive
elicit: true
elicitation-type: selection

inputs:
  - name: archetype_name
    type: selection
    required: true
    options:
      - heroi
      - mentor
      - rebelde
      - criador
      - explorador
      - mago
      - governante
      - amante
      - bobo
    description: "Nome do arquétipo para visualizar"

outputs:
  - type: archetype_detail
    description: "Detalhes completos do arquétipo incluindo físicas, jornada, anti-patterns"

user-confirmation-required: false
---

# Mostrar Arquétipo Detalhado (ATHENAS)

## Step 1: Selecionar Arquétipo

**USE AskUserQuestion** se arquétipo não foi fornecido:

```yaml
AskUserQuestion:
  questions:
    - question: "Qual arquétipo você quer explorar em detalhes?"
      header: "Seleção de Arquétipo"
      multiSelect: false
      options:
        - label: "O Herói"
          description: "Coragem, conquista, superação"
        - label: "O Mentor"
          description: "Sabedoria, ensino, iluminação"
        - label: "O Rebelde"
          description: "Revolução, ruptura, mudança"
        - label: "O Criador"
          description: "Criação, expressão, manifestação"
        - label: "O Explorador"
          description: "Descoberta, liberdade, abertura"
        - label: "O Mago"
          description: "Transformação, poder, magia"
        - label: "O Governante"
          description: "Ordem, controle, estrutura"
        - label: "O Amante"
          description: "Conexão, paixão, união"
        - label: "O Bobo"
          description: "Alegria, leveza, liberdade"
```

---

## Arquétipo Detalhado: [SELECIONADO]

<!-- O sistema retorna detalhes baseado na seleção -->

---

# O HERÓI (The Hero)

## Identidade Arquetípica

**Nome:** O Herói
**Também Conhecido Como:** O Guerreiro, O Atleta, O Conquistador
**Energia Dominante:** Coragem, Conquista, Superação

**Sombra Arquetípica:** Arrogância, necessidade de validação, medo de fracasso
**Luz Arquetípica:** Inspiração para outros, quebra de barreiras, expansão de possibilidades

---

## Conflito Central

**Tensão Primária:** Medo vs Ação

**Manifestações:**
- Medo de inadequação vs Prova de valor
- Zona de conforto vs Desafio
- Vitimização vs Protagonismo
- Mediocridade vs Excelência

---

## Transformação Típica

```yaml
jornada_heroi:
  ponto_partida:
    estado_interno: "Inseguro, duvidando de capacidades, evitando desafios"
    estado_externo: "Vida comum, sem realizações notáveis, seguro mas estagnado"
    identidade: "Pessoa comum, 'só mais um'"

  meio_jornada:
    estado_interno: "Enfrentando medos, testando limites, construindo coragem"
    estado_externo: "Em provação, falhando e aprendendo, saindo da zona de conforto"
    identidade: "Aprendiz em transformação, 'em treinamento'"

  ponto_chegada:
    estado_interno: "Confiante, conhecedor de sua força, abraçando desafios"
    estado_externo: "Conquistas visíveis, superações documentadas, vivendo plenamente"
    identidade: "Herói de própria história, 'vencedor'"
```

---

## Físicas Narrativas do Herói

### Física 1: A Lei da Provação Necessária

**Enunciado:** "O herói precisa falhar antes de vencer"

**Contra-Intuitivo:** Mercado vende "atalho sem dor". Herói abraça que dor é parte essencial.

**Manifestação:**
- Primeira tentativa sempre falha, mas ensina
- Fracasso é dados, não derrota
- Vitória sem provação não transforma identidade

**Aplicação Prática:**
- Currículo que inclui "fase de tentativa e erro"
- Normalização de falhas iniciais
- Métricas de progresso, não perfeição

**Anti-Pattern:** Prometer resultado sem esforço, vender facilidade

---

### Física 2: A Lei da Transformação Pela Adversidade

**Enunciado:** "Quanto maior o medo, maior o crescimento"

**Contra-Intuitivo:** Evitar medo é natural. Herói busca medo para crescer.

**Manifestação:**
- Desafios proporcionais ao nível atual
- Zonas de conforto são expandidas, não eliminadas
- Crescimento mensurável está além do medo

**Aplicação Prática:**
- Estrutura progressiva de desafios
- "Boss battles" em pontos-chave
- Celebração de medos enfrentados

**Anti-Pattern:** Zona de conforto permanente, evitar confronto

---

### Física 3: A Lei do Retorno Transformado

**Enunciado:** "A jornada transforma mais que o destino"

**Contra-Intuitivo:** Foco em resultado final. Herói sabe que QUEM você se torna > O que você conquista.

**Manifestação:**
- Identidade muda durante jornada
- Vitória externa é reflexo de vitória interna
- Capacidade adquirida > Meta alcançada

**Aplicação Prática:**
- Métricas de transformação identitária
- "Antes e depois" de mindset, não só resultado
- Capacidades transferíveis destacadas

**Anti-Pattern:** Foco puro em resultado, negligenciar identidade

---

## Estrutura de Jornada do Herói

### Ato 1: Mundo Comum e Chamado

**Objetivo:** Estabelecer status quo e quebrar inércia

**Físicas Ativas:** [Setup para Física 1]

**Estado do Protagonista:**
- Interno: Inseguro, duvidando, mas inquieto
- Externo: Vida comum, segura mas insatisfatória

**Pontos-Chave:**
1. Apresentação do mundo comum
2. Surgimento de insatisfação
3. Chamado à aventura
4. Resistência inicial
5. Decisão de partir

**Conteúdo Típico (Pré-venda):**
- "Você está preso no mundo comum?"
- Exposição da insatisfação latente
- Chamado para jornada
- Promessa de transformação

**Conteúdo Típico (Pós-venda):**
- Módulo 1: Reconhecimento do ponto de partida
- Definição de missão pessoal
- Comprometimento com jornada

---

### Ato 2: Provações e Transformação

**Objetivo:** Testar, falhar, aprender, crescer

**Físicas Ativas:** Física 1 (Provação), Física 2 (Adversidade)

**Estado do Protagonista:**
- Interno: Oscilando entre medo e coragem, construindo força
- Externo: Enfrentando desafios crescentes, acumulando aprendizados

**Pontos-Chave:**
1. Primeira provação (geralmente falha)
2. Encontro com mentor/aliados
3. Série de testes progressivos
4. "Morte" simbólica (maior fracasso)
5. Ressurreição com nova força

**Ponto de Virada:**
"Ordeal" - Momento de maior adversidade onde herói quase desiste mas descobre força interna.

**Conteúdo Típico (Pré-venda):**
- Histórias de superação
- Prova social de quem enfrentou e venceu
- Normalização do processo difícil

**Conteúdo Típico (Pós-venda):**
- Módulos 2-4: Habilidades progressivas
- Desafios práticos calibrados
- Sistema de suporte para adversidade
- Celebração de pequenas vitórias

---

### Ato 3: Conquista e Retorno

**Objetivo:** Consolidar vitória e integrar nova identidade

**Físicas Ativas:** Física 3 (Retorno Transformado)

**Estado do Protagonista:**
- Interno: Confiante, transformado, incorporando nova identidade
- Externo: Conquista alcançada, vivendo nova realidade

**Pontos-Chave:**
1. Conquista do objetivo
2. Reconhecimento de transformação
3. Retorno ao mundo comum transformado
4. Compartilhamento de sabedoria
5. Aceitação de nova identidade

**Conteúdo Típico (Pré-venda):**
- Showcase de transformação completa
- "Veja quem você pode se tornar"
- Convite para jornada

**Conteúdo Típico (Pós-venda):**
- Módulo final: Integração
- Ritual de passagem
- Certificação ou reconhecimento
- Próxima jornada (upsell ou comunidade)

---

## Anti-Patterns do Arquétipo Herói

### ❌ Anti-Pattern 1: "Facilidade Sem Provação"

**Problema:** Prometer resultado sem esforço ou adversidade

**Por que falha:** Viola Física 1. Sem provação, não há transformação heroica.

**Sintoma:** Cliente conquista resultado mas não incorpora identidade de herói. Resultado não sustenta.

**Correção:** Abraçar dificuldade como feature, não bug. "Isso será difícil, e por isso transformador."

---

### ❌ Anti-Pattern 2: "Vitória Externa Sem Interna"

**Problema:** Foco apenas em resultado mensurável (peso, dinheiro, vendas) sem transformação identitária.

**Por que falha:** Viola Física 3. Herói sem transformação interna volta ao estado inicial.

**Sintoma:** "Efeito sanfona", resultados não sustentam a longo prazo.

**Correção:** Medir transformação identitária. "Você não só perdeu peso, você se tornou pessoa que vive fit."

---

### ❌ Anti-Pattern 3: "Jornada Infinita Sem Conquista"

**Problema:** Provações sem fim, nunca chega em vitória.

**Por que falha:** Herói precisa de vitória para completar arco. Jornada eterna = frustração.

**Sintoma:** Clientes desistem antes do fim, sensação de "nunca é suficiente".

**Correção:** Marcos claros de vitória. Celebração de conquistas. Jornada tem FIM (mesmo que próxima comece depois).

---

## Exemplos de Sucesso (Arquétipo Herói)

### Exemplo 1: Programas de Emagrecimento

**Produto:** Desafio 90 dias de transformação física

**Manifestação do Arquétipo:**
- Conflito: Insatisfação com corpo vs Conquista de corpo desejado
- Provações: Dieta difícil, treinos intensos, momentos de querer desistir
- Transformação: Não só corpo novo, mas identidade de "pessoa fit"

**Físicas Aplicadas:**
- "Vai ser difícil, mas você é mais forte que pensa" (Provação)
- "Seu corpo muda quando sua mente muda" (Transformação Interna)
- "Você não faz dieta, você É saudável" (Nova Identidade)

---

### Exemplo 2: Curso de Vendas de Alta Performance

**Produto:** Treinamento de vendedor mediano para top performer

**Manifestação do Arquétipo:**
- Conflito: Medo de rejeição vs Coragem de prospectar
- Provações: 100 "nãos" para chegar ao "sim", role-plays difíceis
- Transformação: De evitar ligação para caçar oportunidade

**Físicas Aplicadas:**
- "Cada 'não' te aproxima do 'sim'" (Provação)
- "Top performers não têm menos medo, agem apesar dele" (Adversidade)
- "Você não faz vendas, você É vendedor" (Identidade)

---

## Linguagem e Tom do Herói

**Vocabulário-Chave:**
- Conquista, superação, coragem
- Batalha, vitória, provação
- Guerreiro, campeão, vencedor
- Desafio, adversidade, triunfo

**Metáforas Típicas:**
- Jornada épica
- Campo de batalha
- Arena, competição
- Montanha a escalar

**Tom de Voz:**
- Épico e inspiracional
- Motivacional e energético
- Sério mas esperançoso
- Intenso e comprometido

**Frases Típicas:**
- "Você é mais forte do que pensa"
- "A vitória está do outro lado do medo"
- "Heróis são feitos, não nascem"
- "Sua maior batalha é contra seu antigo eu"

---

## Quando Usar Arquétipo Herói

✅ **Use quando:**
- Transformação requer esforço significativo e coragem
- Audiência busca superar medo ou limitação
- Resultado é conquista visível e mensurável
- Processo inclui desafios e provações
- Identidade final é de "vencedor"

❌ **Não use quando:**
- Transformação é sutil e interna (considere Mentor ou Mago)
- Audiência rejeita esforço (considere Bobo)
- Processo é sobre conexão (considere Amante)
- Foco é criatividade sem estrutura (considere Criador)

---

## Próximos Passos

Para diagnosticar se Herói é arquétipo certo para sua oferta:
```
/ATHENAS:tasks:diagnose-brief
```

Para criar framework completo com arquétipo Herói:
```
/ATHENAS:tasks:forge-framework
```

Para ver outros arquétipos:
```
/ATHENAS:tasks:list-archetypes
```

---

**ATHENAS v1.0.0** | Detalhamento de Arquétipo: O HERÓI
**Físicas:** 3 leis principais
**Jornada:** 3 atos clássicos
**Conflito:** Medo vs Ação

<!-- NOTA: Este é um template para O HERÓI. Para outros arquétipos, estrutura similar mas conteúdo específico para cada um. -->
