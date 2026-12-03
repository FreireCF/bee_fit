# BeeFit — Especificação Técnica do Projeto (PROJECT_SPEC)

> **Versão:** 1.0 · **Data:** 30/11/2026 · **Status:** aprovada
> **Público deste documento:** o agente de implementação (Claude Code) e o desenvolvedor (Clecio).
> **Fontes:** `documentação_bee_fit.pdf`, Figma "pdm-quase-final" (página `fluxo-inicial`, exportada em `docs/design/figma_fluxo_inicial.json`), repositório `FreireCF/bee_fit` e o log de decisões aprovado em 30/11/2026.
>
> Este documento é a **fonte da verdade**. Quando ele diverge do Figma, vale este documento (as divergências aprovadas estão marcadas com **[≠ Figma]**). Quando algo **não** estiver especificado aqui, o agente **não decide sozinho**: para e pergunta.

---

## Sumário

1. Visão geral
2. Requisitos funcionais e não funcionais
3. Inventário de telas
4. Funcionalidades e regras de negócio
5. Fluxos de navegação
6. Regras de retorno e pilha de navegação
7. Arquitetura
8. Estrutura de diretórios
9. Gerenciamento de estado
10. Dados: Firestore, catálogo e integração com IA
11. Design system
12. Catálogo de widgets reutilizáveis
13. Bibliotecas e dependências
14. Regras de implementação
15. Estratégia de testes
16. Plano de desenvolvimento incremental e critérios de aceitação
17. Fora do escopo (melhorias futuras)
18. Configuração manual (feita pelo desenvolvedor)

---

## 1. Visão geral

**BeeFit** é um app mobile (Android e iOS, Flutter) que une num só lugar:
- **Alimentação:** registro de refeições por **texto ou foto**, com estimativa automática de calorias e macronutrientes pela API do Claude (modelo Sonnet 5.5).
- **Treino:** sessões de musculação montadas a partir de grupos musculares, registro de séries (reps × carga), timer de descanso, progresso por exercício e registro simples de cardio.
- **Hábito:** **streak** de dias consecutivos com registro, marcos de conquista (7/30/100 dias) e lembrete diário local.

**Público-alvo:** iniciantes em treino e dieta, praticantes de academia que querem acompanhar a progressão de carga, e usuários que desistiram de apps separados por serem trabalhosos.

**Escopo:** MVP sólido e navegável. Implementa o que está no Figma mais as correções aprovadas para os fluxos fecharem. Projeto acadêmico, implementado por uma pessoa com o Claude Code.

---

## 2. Requisitos

### 2.1 Funcionais

| ID | Requisito |
|---|---|
| RF01 | Criar conta em 2 passos (credenciais → dados corporais) com Firebase Auth (e-mail/senha). |
| RF02 | Entrar, sair e redefinir senha por e-mail. |
| RF03 | Calcular a meta calórica diária e as metas de macros a partir do perfil (§4.1). |
| RF04 | Registrar refeição descrevendo-a em texto ou enviando uma foto. A IA estima os itens, e o usuário revisa antes de salvar. |
| RF05 | Editar e excluir refeições; adicionar itens manualmente. |
| RF06 | Ver o histórico de refeições por dia, com navegação por semanas. |
| RF07 | Montar uma sessão de treino escolhendo 1 ou mais grupos musculares. |
| RF08 | Registrar séries (reps e carga) por exercício, com o valor da última vez como referência e timer de descanso. |
| RF09 | Finalizar ou descartar a sessão; ver o resumo do treino. |
| RF10 | Registrar cardio (modalidade, duração, distância opcional) com kcal estimadas. |
| RF11 | Ver o progresso por exercício (carga, repetições, volume) em gráfico, com períodos 1M/3M/6M. |
| RF12 | Calcular e exibir o streak e os marcos de conquista. |
| RF13 | Lembrete diário local, configurável, quando nada foi registrado no dia. |
| RF14 | Ver e editar o perfil; definir uma meta calórica manual. |
| RF15 | Home com o resumo do dia: calorias e macros consumidos × meta, treino de hoje e streak. |

### 2.2 Não funcionais

| ID | Requisito |
|---|---|
| RNF01 | Android e iOS a partir do mesmo código. Telas de teste: 360×640 até 430×932. |
| RNF02 | Interface 100% em pt-BR. Datas `dd/MM/aaaa`, hora 24h, decimal com vírgula. |
| RNF03 | Funciona offline para leitura e escrita de dados já sincronizados (cache offline do Firestore). Só a análise por IA exige internet. |
| RNF04 | Cada usuário acessa somente os próprios dados (regras do Firestore, §10.2). |
| RNF05 | A chave da API da Anthropic **nunca** aparece em código-fonte nem em commits (§10.5). |
| RNF06 | Fidelidade visual à linguagem das telas de Treino do Figma (§11). |
| RNF07 | Acessibilidade básica: áreas de toque ≥ 44 px, contraste dos tokens, `Semantics` em ícones de ação, texto escalável até 1,3×. |
| RNF08 | `flutter analyze` sem avisos e `flutter test` verde ao fim de cada fase. |
| RNF09 | Feedback em toda ação assíncrona: carregando, sucesso e erro. |

---

## 3. Inventário de telas

Legenda da coluna **Figma**: ✔ existe · ✎ existe e muda · ✚ não existe (nova).

| # | Tela | Rota | Figma | Frame de referência |
|---|---|---|---|---|
| T01 | Splash | `/splash` | ✚ | — (logo placeholder + carregando) |
| T02 | Login | `/login` | ✔ | `tela-login` (138:3615) |
| T03 | Esqueci a senha | `/esqueci-senha` | ✚ | — (usar o padrão visual do Cadastro) |
| T04 | Cadastro · passo 1 | `/cadastro` | ✔ | `tela-criar-conta` (138:3632) |
| T05 | Cadastro · passo 2 | `/cadastro/dados` | ✎ | `tela-criar-conta-pt2` (138:3644) + nível de atividade + "Manter massa corporal" |
| T06 | Início (Home) | `/inicio` | ✎ | `home` (123:117), redesenhada (DS4) + badge de streak |
| T07 | Histórico de refeições | `/refeicoes` | ✎ | `historico de refeições` (123:1007), redesenhada + seletor de semana/dia |
| T08 | Adicionar refeição | `/refeicao/nova` | ✎ | `adicionar refeiçao` (123:1020), sem barra inferior, 5 tipos |
| T09 | Editar refeição | `/refeicao/:id/editar` | ✎ | `editar refeiçao` (123:1173), mesma tela da T08 em modo edição + Excluir |
| T10 | Bottom sheet · itens da refeição | (modal) | ✚ | — |
| T11 | Bottom sheet · origem da foto | (modal) | ✚ | — |
| T12 | Treinos · seleção de grupos | `/treinos` | ✎ | `tela-selecao-treino` (123:2693) / `tela-peito-selecionado` (123:2679) + ícone de Progresso + banner de sessão ativa |
| T13 | Sessão · lista de exercícios | `/treinos/sessao` | ✎ | `selecionar-exercicio-peito` (123:2729) + seções por grupo + Finalizar/Descartar |
| T14 | Exercício · registro de séries | `/treinos/sessao/exercicio/:id` | ✔ | `tela-exercicio` (123:2708) |
| T15 | Bottom sheet · adicionar exercício | (modal) | ✚ | — |
| T16 | Resumo do treino | `/treinos/sessao/resumo` | ✚ | — |
| T17 | Registrar cardio | `/treinos/cardio` | ✚ | — |
| T18 | Progresso | `/treinos/progresso?exercicio=` | ✎ | `tela-progresso` (123:2746), linhas sem chevron |
| T19 | Histórico do exercício ("Ver tudo") | `/treinos/progresso/historico?exercicio=` | ✚ | — |
| T20 | Perfil | `/perfil` | ✎ | `tela_perfil/streak` (138:1947), redesenhada + ações |
| T21 | Editar dados | `/perfil/editar` | ✚ | reaproveita o formulário da T05 |
| T22 | Lembretes | `/perfil/lembretes` | ✚ | — |

Telas novas (✚) seguem os mesmos tokens e widgets do design system. Nenhuma tela nova inventa padrão visual próprio.

---

## 4. Funcionalidades e regras de negócio

> Todas as regras de cálculo desta seção ficam em **serviços puros do domínio** (§7.2) e têm **testes unitários obrigatórios** (§15).

### 4.1 Perfil, meta calórica e macros

**Campos do perfil:** nome, sexo (`feminino`|`masculino`), idade (anos), peso (kg), altura (cm), nível de atividade, objetivo.

**Validações (cadastro e edição):**

| Campo | Regra |
|---|---|
| Nome completo | obrigatório, ≥ 2 caracteres após trim |
| E-mail | obrigatório, formato válido |
| Senha | obrigatória, **≥ 8 caracteres** (cadastro **e** login) |
| Confirmar senha | igual à senha |
| Idade | inteiro de 14 a 100 |
| Peso | 30 a 300 kg, aceita uma casa decimal com vírgula |
| Altura | inteiro de 120 a 230 cm |
| Sexo, nível de atividade, objetivo | obrigatórios |

**Nível de atividade [≠ Figma]**: seletor novo no passo 2.

| Valor | Rótulo | Fator |
|---|---|---|
| `sedentario` | Sedentário (pouco ou nenhum exercício) | 1,2 |
| `leve` | Leve (1–3 dias/semana) | 1,375 |
| `moderado` | Moderado (3–5 dias/semana) | 1,55 |
| `alto` | Alto (6–7 dias/semana) | 1,725 |
| `muitoAlto` | Muito alto (treino intenso ou trabalho físico) | 1,9 |

**Objetivo [≠ Figma]**: três cartões, `emagrecer` "Emagrecer", `manter` **"Manter massa corporal"** (novo) e `ganharMassa` "Ganhar massa".

**Meta calórica (Mifflin-St Jeor):**
```
TMB masculino = 10 × pesoKg + 6,25 × alturaCm − 5 × idade + 5
TMB feminino  = 10 × pesoKg + 6,25 × alturaCm − 5 × idade − 161
GET           = TMB × fatorAtividade
ajuste        = emagrecer: −500 | manter: 0 | ganharMassa: +300
meta          = max(GET + ajuste, piso)      piso: feminino 1200 | masculino 1500
metaFinal     = arredondar para o múltiplo de 10 mais próximo
```
- `metaKcalCalculada` é recalculada e salva sempre que o perfil muda.
- `metaKcalManual` (opcional), se preenchida, **sobrescreve** a calculada em todo o app. O Perfil oferece "Voltar ao cálculo automático", que apaga a manual.
- **Meta efetiva** = `metaKcalManual ?? metaKcalCalculada`.

**Metas de macros** (anéis da Home), a partir da meta efetiva:
```
proteinaG = pesoKg × (objetivo == manter ? 1,6 : 2,0)
gorduraG  = (metaEfetiva × 0,25) / 9
carboG    = max(0, (metaEfetiva − proteinaG × 4 − gorduraG × 9) / 4)
```
Valores exibidos arredondados para inteiro.

### 4.2 Alimentação

**Tipos de refeição [≠ Figma]:** `cafe` "Café da manhã", `almoco` "Almoço", `lanche` "Lanche", `jantar` "Jantar", `outros` "Outros". O seletor vira uma linha com **rolagem horizontal** de 5 cartões (o Figma tem 3).

**Pré-seleção pelo horário** da refeição (nunca seleciona "Outros"):

| Horário | Tipo |
|---|---|
| 00:00–09:59 | café |
| 10:00–14:59 | almoço |
| 15:00–17:59 | lanche |
| 18:00–23:59 | jantar |

A pré-seleção é refeita quando o usuário muda a hora, **a menos que** ele já tenha escolhido um tipo manualmente.

**Data e hora:** padrão = agora. Permite datas passadas e **não permite futuro** (o date/time picker limita, e a validação no salvar também). Quando aberta a partir do Histórico com outro dia selecionado, a data vem preenchida com esse dia e a hora atual, ajustada para não ficar no futuro.

**Análise por IA (texto ou foto):**
1. **Texto:** campo com dica "Ex.: 2 ovos mexidos e 1 pão francês" (substitui "Pesquisar refeição"). Ao enviar, chama a IA.
2. **Foto:** o ícone da câmera abre um bottom sheet (T11) com "Tirar foto" e "Escolher da galeria" (`image_picker`, `maxWidth: 1024`, `imageQuality: 80`, JPEG). Ao escolher, chama a IA.
3. Durante a análise: o card de resultado mostra loading ("Analisando sua refeição…") e os botões ficam desabilitados.
4. **Sucesso:** o card de resultado lista os itens (`gramas` + `nome`) e o total em kcal. O lápis abre o bottom sheet de itens (T10).
5. **Falha** (sem rede, timeout de 30 s, resposta inválida, "não é comida"): mensagem no card com "Tentar novamente" **e** "Adicionar item manualmente".
6. Uma nova análise com itens já existentes **substitui** os itens, após confirmação ("Substituir os itens atuais?").
7. A foto **nunca** é armazenada (nem no aparelho, nem no Firebase). Ela é descartada depois da resposta.
8. Não há base nutricional externa. Os detalhes do prompt e do contrato de resposta estão em §10.4.

**Bottom sheet de itens (T10):**
- Lista de itens com nome, gramas (editável), kcal e P/C/G.
- Alterar as gramas recalcula kcal e macros **proporcionalmente** aos valores originais do item: `novoValor = valorOriginal × novasGramas / gramasOriginais`.
- Remover item (ícone de lixeira, sem confirmação; desfazer via SnackBar).
- "Adicionar item manualmente": formulário com nome, gramas, kcal, proteína, carbo e gordura (todos obrigatórios, ≥ 0). O item fica com `origem` do item igual a `manual`.
- "Concluir" fecha e atualiza o card de resultado.

**Salvar ("Registrar refeição"):** exige ≥ 1 item, tipo, data e hora válidas. Calcula os `totais` (soma dos itens) e define `origem` da refeição: `foto` se a última análise foi por foto, `texto` se foi por texto, `manual` se todos os itens são manuais. Grava no Firestore e volta para a origem com SnackBar "Refeição registrada" (§6).

**Editar (T09):** a mesma tela, preenchida. Título "Editar refeição". Botão principal "Salvar alterações". Botão secundário **"Excluir refeição" [≠ Figma]** com confirmação ("Excluir refeição? Esta ação não pode ser desfeita."). Busca e câmera continuam disponíveis (regra 6 acima).

**Histórico de refeições (T07):**
- Faixa da semana (componente StreakWeek do Figma) com rótulos **S T Q Q S S D** (segunda a domingo).
  - Dia com registro (refeição ou treino) → círculo preenchido (dia cumprido do streak).
  - Dia selecionado → destaque de seleção. Hoje → contorno.
  - Dias futuros → desabilitados.
  - **Tocar num dia** seleciona o dia e lista as refeições dele.
  - **Setas [≠ Figma]** ‹ › trocam de semana (a seta › fica desabilitada na semana atual).
- Lista de refeições do dia em ordem de horário: ícone do tipo, nome do tipo, hora, itens e total kcal, lápis → editar.
- Estado vazio: "Nenhuma refeição registrada neste dia" + botão.
- Botão "Registrar refeição" → T08.

### 4.3 Treino

**Grupos (catálogo empacotado, §10.3):** Peito, Costas, Pernas, Ombros, Braços, Abdômen (cartões quadrados, multisseleção) + **Cardio** (cartão largo, abre T17).

**Exercício do catálogo:** id, nome, grupo, músculos (tags), prescrição padrão (`series`, `repsMin`, `repsMax` **ou** `ateFalha`), instruções (lista de passos) e imagem (opcional; no MVP é **placeholder com o ícone do grupo**, §10.3).

**Montagem da sessão:**
- Na T12 o usuário seleciona ≥ 1 grupo (o cartão fica no estado "Selecionado" do Figma). "Iniciar treino" fica desabilitado sem seleção.
- Ao iniciar, cria a **sessão ativa** com todos os exercícios dos grupos escolhidos, na ordem do catálogo, agrupados **em seções por grupo**.
- Título da sessão: nomes dos grupos unidos por " + " (ex.: "Peito + Costas").
- **Só existe uma sessão ativa por vez.** Enquanto ela existir, a T12 mostra o banner "Treino em andamento · Continuar" no topo, e o botão vira "Continuar treino". Não é possível iniciar outra sessão.

**Status do exercício na sessão (cartão da T13):**

| Status | Regra | Subtítulo |
|---|---|---|
| Pendente | 0 séries feitas | "4 séries · 8–10 reps" (ou "3 séries · até a falha") |
| Em andamento | ≥ 1 série feita e menos que as séries prescritas | "Série 3 de 4 · em andamento" |
| Concluído | séries feitas ≥ séries prescritas | ícone de check verde |

- Cabeçalho da T13: título da sessão + "X de N concluídos".
- **"Adicionar exercício" / "+ Exercício"** abre o bottom sheet T15 com os exercícios do catálogo **somente dos grupos escolhidos na sessão** que ainda não estão nela. Se todos já estiverem, mostra o estado vazio "Todos os exercícios destes grupos já estão no treino".
- A ordem de execução é livre: o usuário toca em qualquer exercício.
- **Menu da T13:** "Descartar treino" (confirmação "Descartar treino? As séries registradas serão perdidas.").
- **"Finalizar treino" [≠ Figma]**, botão principal da T13:
  - Se **nenhuma** série foi feita em nenhum exercício → bloqueado, com a mensagem "Registre ao menos uma série para finalizar".
  - Se há exercícios sem série feita → confirmação "Alguns exercícios não foram feitos. Finalizar mesmo assim?".
  - Ao finalizar, grava em `sessoes` **apenas exercícios com ≥ 1 série feita** e **apenas as séries feitas**, apaga a sessão ativa e vai para o Resumo (T16).

**Registro de séries (T14):**
- Cabeçalho: nome do exercício, "‹Grupo› · exercício i de N" (posição na sessão), **Timer de descanso** à direita.
- Barra de progresso segmentada: N segmentos (exercícios da sessão). Verde = concluído, azul = atual, cinza = demais.
- Card do exercício: miniatura (placeholder), tags de músculos, **badge de recorde** (maior carga já registrada no exercício, oculto se não houver histórico) e **"Última vez"**: `séries×repsDaMelhorSérie · cargaMáx` da última sessão finalizada com o exercício (ex.: "3×8 · 62,5 kg"), ou "Primeira vez" se não houver.
- Tabela de séries: linhas pré-criadas = séries prescritas. Colunas Série / Reps / Carga (kg) / check.
  - Linha atual: campos editáveis com a dica "anterior N", que é o valor da **mesma série** (mesmo índice) na última sessão finalizada com o exercício.
  - Teclado numérico. Carga aceita decimal com vírgula (passo livre), reps inteiro ≥ 1.
  - Check: marca a série como feita (exige reps e carga preenchidos; carga 0 é permitida para peso corporal). Desmarcar é permitido.
  - "Adicionar série" acrescenta uma linha. Linhas extras não feitas podem ser removidas (deslizar).
- **Cada alteração é salva na sessão ativa** (Firestore com cache offline), sem botão salvar.
- Botões: **"+ Exercício"** (abre T15) e **"Progresso ›"** (abre T18 do exercício atual).
- Uma ação de **"Ver instruções"** no card abre um bottom sheet com os passos do catálogo (a documentação pede instruções).

**Timer de descanso:** mostra `mm:ss` do tempo decorrido desde `ultimaSerieEm` (o momento da última série marcada como feita **em qualquer exercício da sessão**). Antes da primeira série, mostra "00:00" parado. Reinicia a cada nova série feita. Só exibição: sem alarme nem som.

**Resumo do treino (T16):** título da sessão, data, **duração total** (`fim − inicio`), número de exercícios feitos, total de séries, **volume total** (Σ reps × kg) e a lista de **recordes batidos** (exercícios em que a carga máxima desta sessão superou a de todas as sessões anteriores). Botão "Concluir" → T12.

### 4.4 Cardio (T17) [≠ Figma: tela nova]

- Campos: modalidade (seleção), duração em minutos (obrigatório, 1–600), distância em km (opcional, decimal), data e hora (padrão agora, sem futuro).
- **Modalidades e MET:**

| id | Rótulo | MET |
|---|---|---|
| `corrida` | Corrida | 9,8 |
| `caminhada` | Caminhada | 3,5 |
| `bicicleta` | Bicicleta | 7,5 |
| `esteira` | Esteira | 8,0 |
| `eliptico` | Elíptico | 5,0 |
| `pularCorda` | Pular corda | 11,0 |

- `kcalEstimadas = arredondar(MET × pesoKg × duracaoMin / 60)`, exibidas em tempo real antes de salvar.
- Salvar → grava em `cardio`, SnackBar "Cardio registrado" e volta para T12.

### 4.5 Progresso (T18, T19)

- **Por exercício.** O seletor no topo lista **apenas exercícios com ≥ 1 sessão finalizada**. Aberto pela T14, já vem com o exercício atual; pelo ícone da T12, vem com o exercício treinado mais recentemente.
- **Métricas por sessão** do exercício:
  - **Carga** = maior `cargaKg` entre as séries da sessão.
  - **Repetições** = maior `reps` numa série da sessão.
  - **Volume** = Σ (reps × cargaKg) da sessão.
- Controle segmentado Carga / Repetições / Volume e período **1M / 3M / 6M** (contado a partir de hoje).
- Card de estatística: valor da **última sessão** no período + unidade, e o **delta** (último − primeiro do período), por exemplo "+7,5 kg em 3 meses" (verde se ≥ 0; neutro/cinza se negativo, sem vermelho).
- Gráfico de linha com área (`fl_chart`), um ponto por sessão, último ponto destacado em amarelo.
- **Recorde** = sessão com a maior carga de todas (primeira ocorrência), que recebe o badge "Recorde" na lista.
- "Últimos treinos": as 3 sessões mais recentes (data, carga máx., `séries×reps`), **sem chevron** [≠ Figma].
- "Ver tudo" → T19: a mesma linha para todas as sessões, mais recentes primeiro.
- Estado vazio (nenhum exercício treinado ainda): "Finalize um treino para ver seu progresso".

### 4.6 Streak

- **Dia cumprido** = dia (fuso do aparelho) com ≥ 1 refeição **ou** ≥ 1 sessão finalizada **ou** ≥ 1 cardio.
- **Calculado a partir dos registros**, nunca salvo como contador.
- Algoritmo: conjunto D de datas locais cumpridas. Se hoje ∈ D, começa em hoje; senão, começa em ontem. Conta os dias consecutivos para trás enquanto estiverem em D. **Hoje sem registro não quebra a sequência.**
- Marcos: 7, 30 e 100 dias. Rótulo de cada marco no Perfil: **"Conquistado"** se `streakAtual ≥ marco`; **"Próximo"** para o primeiro marco não atingido; os demais exibem o título do marco (7 "Iniciante", 30 "Consistente", 100 "Lenda").
- Exibição: badge amarelo com o número (Home [≠ Figma] e T12), card "Sua sequência" no Perfil e faixa da semana no Histórico.
- A janela de consulta para o cálculo é limitada (ex.: últimos 400 dias) para não ler o histórico inteiro.

### 4.7 Home (T06)

- Título **"BeeFit"** (ou `BeeLogo` quando houver) + badge de streak à direita.
- **Card Calorias diárias:** barra "X de META kcal" e 3 anéis (Proteína, Carboidratos, Gorduras) com "consumido / meta g". Botão "Registrar refeição" → T08 (origem: Home).
- **Card Exercícios:** o treino **mais recente de hoje**:
  - Musculação: título da sessão, duração, volume e nº de exercícios.
  - Cardio: modalidade, min, km (se houver), kcal (pílulas do Figma).
  - Sem treino hoje: estado vazio "Nenhum treino hoje" + "Registrar treino".
  - Sessão ativa em andamento: "Treino em andamento" + "Continuar treino".
  - Botão "Registrar treino" → troca para a aba Treinos (§6).
- Não existe agenda de treinos.

### 4.8 Perfil (T20–T22)

- **T20:** avatar com as iniciais, nome, "Membro desde ‹data›", idade / altura / peso; card "Meta calórica atual" (indica "manual" quando for o caso); card "Sua sequência" com os marcos; lista de ações: **Editar dados**, **Lembretes** e **Sair da conta** (confirmação "Sair da conta?").
- **T21 Editar dados:** formulário do passo 2 (nome editável, sem e-mail/senha) + seção "Meta calórica" com interruptor "Definir meta manualmente" e campo numérico (800–6000 kcal), ou o botão "Voltar ao cálculo automático". Salvar recalcula `metaKcalCalculada`.
- **T22 Lembretes:** interruptor "Lembrete diário" e seletor de horário (padrão **18:00**). Ao ligar, pede permissão de notificação (Android 13+ e iOS). Se negada, explica e desliga o interruptor.

### 4.9 Lembrete diário (notificação local)

- Texto: título "BeeFit", corpo "Não perca seu streak! Registre uma refeição ou um treino hoje." (quando o streak atual for > 0, acrescenta "Você está em N dias.").
- Agenda individualmente os **próximos 7 dias** no horário configurado, com ids fixos, e **pula hoje** se hoje já estiver cumprido ou se o horário já passou.
- Reagenda: na abertura do app, depois de qualquer registro (refeição, sessão, cardio) e ao mudar as configurações.
- Desligado → cancela todos. Ao sair da conta → cancela todos.

### 4.10 Autenticação

- **Login (T02):** e-mail, senha (≥ 8), "Esqueci minha senha" → T03, "Criar conta" → T04. Erros do Firebase traduzidos (e-mail ou senha incorretos, muitas tentativas, sem conexão).
- **Cadastro:** o passo 1 coleta nome, e-mail, senha e confirmação, e só valida localmente (nenhuma chamada ao Firebase). O passo 2 coleta os dados corporais. **"Criar conta" no passo 2** chama `createUserWithEmailAndPassword` e cria o documento `users/{uid}` com o perfil e as metas.
  - E-mail já em uso → volta para o passo 1 com o erro no campo de e-mail, preservando os dados.
  - Sucesso → **vai direto para a Home** [≠ Figma: o protótipo volta ao Login].
- **Esqueci a senha (T03):** campo de e-mail → `sendPasswordResetEmail` → mensagem "Se o e-mail estiver cadastrado, você receberá um link para redefinir a senha." (a mesma mensagem para qualquer e-mail).
- **Sair:** `signOut` → o redirect leva ao Login, cancela os lembretes e limpa os providers do usuário.

---

## 5. Fluxos de navegação

### 5.1 Mapa de rotas

```
/splash                                     T01  decide o destino pelo estado de auth
/login                                      T02
/esqueci-senha                              T03
/cadastro                                   T04  passo 1
/cadastro/dados                             T05  passo 2
── StatefulShellRoute.indexedStack (barra inferior; 1 pilha por aba) ──
  Aba 0  /inicio                            T06
  Aba 1  /refeicoes                         T07
  Aba 2  /treinos                           T12
         /treinos/sessao                    T13
         /treinos/sessao/exercicio/:id      T14
         /treinos/sessao/resumo             T16
         /treinos/cardio                    T17
         /treinos/progresso?exercicio=ID    T18  (mesma rota para as duas origens)
         /treinos/progresso/historico?exercicio=ID   T19
  Aba 3  /perfil                            T20
         /perfil/editar                     T21
         /perfil/lembretes                  T22
── Rotas no navigator RAIZ (sobre o shell, SEM barra inferior) ──
/refeicao/nova?tipo=&data=                  T08
/refeicao/:id/editar                        T09
```

- Os caminhos ficam centralizados numa classe de constantes (ex.: `AppRoutes`). **Nada de string literal de rota espalhada pelo código.**
- Parâmetros: ids por path (`:id`); filtros e opções por query (`?exercicio=`, `?tipo=`, `?data=` no formato ISO `aaaa-MM-dd`). Objetos completos **não** são passados por `extra`: a tela lê o dado pelo provider a partir do id. Isso mantém as rotas restauráveis.
- A barra inferior aparece em **todas** as rotas do shell, inclusive nas telas empilhadas da aba (como no Figma), e **não** aparece em T08/T09 nem nas rotas de autenticação.

### 5.2 Guarda de rotas (redirect central)

O `redirect` do `GoRouter` observa o estado de autenticação e de perfil via Riverpod (`refreshListenable`):

| Situação | Rota pedida | Resultado |
|---|---|---|
| Auth ainda carregando | qualquer | `/splash` |
| Sem login | fora de `/login`, `/cadastro*`, `/esqueci-senha` | `/login` |
| Logado, perfil existe | `/splash`, `/login`, `/cadastro*`, `/esqueci-senha` | `/inicio` |
| Logado, **sem** documento de perfil | qualquer, exceto `/cadastro/dados` | `/cadastro/dados` (caso raro: falha entre criar a conta e gravar o perfil; nesse modo o passo 2 só grava o perfil) |

### 5.3 Fluxos principais

1. **Primeiro acesso:** Splash → Login → Criar conta → Passo 1 → Passo 2 → *(conta criada)* → Início.
2. **Acesso recorrente:** Splash → Início (sessão do Firebase persistida).
3. **Registrar refeição:** Início ou Refeições → Adicionar refeição → (texto/foto → IA → revisar itens) → Registrar → volta para a origem.
4. **Editar/excluir refeição:** Refeições → lápis → Editar → Salvar ou Excluir → Refeições.
5. **Treino de musculação:** Treinos → selecionar grupos → Iniciar → Sessão → Exercício → séries → (Progresso) → voltar → … → Finalizar → Resumo → Treinos.
6. **Cardio:** Treinos → Cardio → Salvar → Treinos.
7. **Progresso avulso:** Treinos → ícone de gráfico → Progresso → Ver tudo.
8. **Perfil:** Perfil → Editar dados / Lembretes / Sair.

### 5.4 Navegação entre funcionalidades

| Gatilho | Ação |
|---|---|
| Home › "Registrar refeição" | `push('/refeicao/nova')` (navigator raiz) |
| Home › "Registrar treino" / "Continuar treino" | `go('/treinos')`, ou `go('/treinos/sessao')` se houver sessão ativa (troca de aba, **não** empilha na Home) |
| Refeições › "Registrar refeição" | `push('/refeicao/nova?data=…')` |
| Refeições › lápis | `push('/refeicao/:id/editar')` |
| Treinos › "Iniciar/Continuar treino" | `push('/treinos/sessao')` |
| Sessão › exercício | `push('/treinos/sessao/exercicio/:id')` |
| Exercício › "Progresso" | `push('/treinos/progresso?exercicio=ID')` |
| Treinos › ícone de gráfico | `push('/treinos/progresso')` |
| Sessão › "Finalizar" | grava → `go('/treinos/sessao/resumo')`, o que tira T13/T14 da pilha |
| Resumo › "Concluir" | `go('/treinos')` |

---

## 6. Regras de retorno e pilha de navegação

**Princípios:**
1. A seta voltar do app e o botão voltar do Android têm **o mesmo comportamento**, salvo indicação.
2. O botão voltar do Android fecha **primeiro** qualquer overlay aberto (diálogo, bottom sheet, picker, teclado).
3. Confirmações de saída usam **`PopScope`** (`canPop: false` + `onPopInvokedWithResult`), compatível com o *predictive back* do Android 14+. **Nunca `WillPopScope`.**
4. **Depois do login, nunca há como voltar às telas de autenticação**; depois de sair, nunca há como voltar ao app. Entrar, criar conta e sair usam `go`, que substitui a pilha.
5. Telas abertas a partir de origens diferentes (T08, T18) retornam **para a origem real**, porque são abertas com `push` sobre a pilha de quem as chamou.

**Abas:**
- Trocar de aba **preserva a pilha** de cada aba (`indexedStack`).
- **Tocar na aba já ativa volta para a raiz dela** (`goBranch(index, initialLocation: true)`).
- Botão voltar do Android **na raiz** de Refeições, Treinos ou Perfil → vai para a aba **Início**. Na raiz de Início → fecha o app.

**Tabela por tela:**

| Tela | Seta / voltar do Android leva para | Confirmação antes de sair |
|---|---|---|
| T01 Splash | — (não há voltar) | — |
| T02 Login | Android: fecha o app. Sem seta. | Não |
| T03 Esqueci a senha | Login | Não |
| T04 Cadastro passo 1 | Login | **Sim**, se algum campo foi preenchido: "Descartar cadastro?" |
| T05 Cadastro passo 2 | Passo 1 (dados preservados) | Não |
| T06 Início | Android: fecha o app | Não |
| T07 Refeições | Aba Início | Não |
| T08 Adicionar refeição | Origem (Home ou Histórico) | **Sim**, se houver itens ou texto não enviado: "Descartar refeição?" |
| T09 Editar refeição | Histórico | **Sim**, se houve alteração não salva: "Descartar alterações?" |
| T12 Treinos | Aba Início | Não |
| T13 Sessão | T12 (com o banner "Treino em andamento"). **A sessão não é perdida.** | Não. Descartar e Finalizar têm confirmação própria. |
| T14 Exercício | T13 (as séries já estão salvas) | Não |
| T16 Resumo | T12 (a sessão finalizada não está mais na pilha) | Não |
| T17 Cardio | T12 | **Sim**, se algum campo foi preenchido |
| T18 Progresso | Origem: T14 **ou** T12 | Não |
| T19 Ver tudo | T18 | Não |
| T20 Perfil | Aba Início | Não |
| T21 Editar dados | T20 | **Sim**, se houve alteração não salva |
| T22 Lembretes | T20 (as alterações são salvas na hora) | Não |

**Diálogo padrão de descarte:** título conforme a tabela; mensagem "As informações preenchidas serão perdidas."; ações "Continuar editando" (padrão) e "Descartar" (destrutiva).

---

## 7. Arquitetura

### 7.1 Visão geral

**Organização por funcionalidade (feature-first) com 3 camadas simples**, Riverpod para estado e injeção de dependência, go_router para navegação e Firebase como backend.

```
presentation  ──►  domain  ◄──  data
(telas, widgets,   (entidades,     (repositórios concretos,
 providers)         interfaces,     DTOs, Firestore,
                    serviços puros) API Anthropic, assets)
```

### 7.2 Camadas

**domain** (Dart puro: **sem** `flutter`, `firebase_*`, `cloud_firestore` nem `http`):
- **Entidades** imutáveis (`freezed`): `UserProfile`, `Meal`, `MealItem`, `MuscleGroup`, `Exercise`, `CardioModality`, `WorkoutSession`, `SessionExercise`, `SetEntry`, `CardioEntry`, `ExerciseProgressPoint`…
- **Interfaces de repositório** (classes abstratas): `AuthRepository`, `ProfileRepository`, `MealRepository`, `MealAnalysisRepository`, `CatalogRepository`, `WorkoutRepository` (sessões finalizadas + sessão ativa), `CardioRepository`.
- **Serviços puros** com as regras do §4: `CalorieGoalCalculator`, `MacroGoalCalculator`, `MealTypeResolver`, `MealItemScaler`, `StreakCalculator`, `ExerciseProgressCalculator`, `SessionStatusResolver`, `CardioCalorieCalculator`, `PersonalRecordDetector`.
- **Sem classes de "use case".** Os notifiers chamam os repositórios e os serviços diretamente.

**data:**
- Implementações concretas dos repositórios (`FirestoreMealRepository`, `AnthropicMealAnalysisRepository`, `AssetCatalogRepository`…).
- DTOs com `json_serializable`, convertendo `Timestamp` ↔ `DateTime` e os enums ↔ strings do Firestore. **Entidades nunca são serializadas diretamente.**
- Captura exceções de Firebase, HTTP e parse, e relança como `AppException` (§7.4).

**presentation:**
- Telas, widgets da feature e providers/notifiers.
- Não acessa Firebase nem HTTP diretamente: só via providers de repositório.

**Regras de dependência:**
- `presentation → domain ← data`. O `domain` não depende de nada do projeto.
- Uma feature **não importa** o `data/` nem os widgets internos de outra. Quando precisa de dados de outra feature, consome os **providers públicos** dela (ex.: `home` lê providers de `meals`, `workout`, `profile` e `streak`).
- Tudo que for compartilhado de verdade vai para `core/`.

### 7.3 Injeção de dependência

Feita **somente com Riverpod**: cada repositório e serviço é exposto por um provider (`@Riverpod(keepAlive: true)` para repositórios e serviços). Nos testes, os providers são sobrescritos com fakes/mocks via `ProviderContainer(overrides: […])`. **Sem get_it nem service locator.**

### 7.4 Tratamento de erros

- `core/errors/app_exception.dart`: classe **sealed** `AppException` com `message` (pt-BR, pronta para exibir):
  `NetworkException`, `AuthException(code)`, `PermissionException`, `NotFoundException`, `ValidationException`, `AiException(kind)` (`semComida`, `respostaInvalida`, `limite`, `indisponivel`), `UnknownException`.
- **Mapeadores:** `FirebaseAuthException.code` → mensagens (credenciais inválidas, e-mail em uso, senha fraca, muitas tentativas, sem rede); `FirebaseException` → Network/Permission/Unknown; erros HTTP da Anthropic (401/403 → indisponível, 429 → limite, 5xx/timeout → indisponível).
- **UI:** erro de carregamento → `BeeErrorState` com "Tentar novamente" (invalida o provider); erro de ação → `showBeeSnackBar(..., type: error)`. Erros inesperados são logados com `debugPrint` em debug (**sem `print`**).
- Sem `Either`/`Result`: o `AsyncValue` carrega o erro.

### 7.5 Persistência

- **Remota:** Cloud Firestore, com o cache offline padrão do mobile ativo. A sessão ativa sobrevive ao fechamento do app por esse cache.
- **Local:** só o catálogo (assets, somente leitura). **Sem** hive, sqflite ou shared_preferences.

---

## 8. Estrutura de diretórios

```
bee_fit/                                   (pacote Dart renomeado de app_treino → bee_fit)
├── CLAUDE.md
├── docs/
│   ├── PROJECT_SPEC.md
│   └── design/figma_fluxo_inicial.json
├── env.example.json                       ← modelo sem segredo (versionado)
├── env.json                               ← chave real (NO .gitignore, nunca versionado)
├── firestore.rules
├── assets/
│   ├── catalog/
│   │   ├── catalog.json                   grupos, exercícios, modalidades de cardio
│   │   └── images/                        (vazio no MVP; imagens futuras .webp)
│   ├── icons/                             peito.svg, costas.svg, pernas.svg, ombros.svg, biceps.svg, triceps.svg, abdomen.svg…
│   └── fonts/                             Poppins-Regular/Medium/SemiBold/Bold.ttf
├── lib/
│   ├── main.dart                          bootstrap: WidgetsFlutterBinding, Firebase.initializeApp, intl pt_BR, ProviderScope
│   ├── firebase_options.dart              gerado pelo FlutterFire CLI
│   ├── app/
│   │   ├── app.dart                       MaterialApp.router (tema, localizações pt-BR, router)
│   │   ├── router/
│   │   │   ├── app_router.dart            GoRouter + redirect + shell
│   │   │   ├── app_routes.dart            constantes de caminho e helpers de URL
│   │   │   └── scaffold_with_nav_bar.dart shell com BeeBottomNav e regra de voltar das abas
│   │   └── theme/app_theme.dart           ThemeData a partir dos tokens
│   ├── core/
│   │   ├── config/env.dart                leitura de String.fromEnvironment('ANTHROPIC_API_KEY')
│   │   ├── design_system/
│   │   │   ├── tokens/                    app_colors.dart, app_typography.dart, app_spacing.dart, app_radius.dart, app_shadows.dart
│   │   │   └── widgets/                   bee_*.dart (§12.1)
│   │   ├── errors/                        app_exception.dart, firebase_error_mapper.dart
│   │   ├── services/                      notification_service.dart, image_picker_service.dart, clock.dart (DateTime injetável)
│   │   └── utils/                         formatters.dart (pt-BR), date_utils.dart, validators.dart
│   └── features/
│       ├── auth/
│       │   ├── data/                      firebase_auth_repository.dart
│       │   ├── domain/                    auth_repository.dart
│       │   └── presentation/              screens/ (splash, login, forgot_password, signup_step1, signup_step2), providers/, widgets/
│       ├── profile/
│       │   ├── data/                      firestore_profile_repository.dart, dtos/
│       │   ├── domain/                    user_profile.dart, profile_repository.dart, calorie_goal_calculator.dart, macro_goal_calculator.dart
│       │   └── presentation/              screens/ (profile, edit_profile, reminders), widgets/ (profile_form…), providers/
│       ├── meals/
│       │   ├── data/                      firestore_meal_repository.dart, anthropic_meal_analysis_repository.dart, dtos/
│       │   ├── domain/                    meal.dart, meal_item.dart, meal_type.dart, repositories, meal_type_resolver.dart, meal_item_scaler.dart
│       │   └── presentation/              screens/ (meal_history, meal_form), widgets/ (meal_card, meal_type_selector, analysis_result_card, meal_items_sheet, photo_source_sheet, week_strip), providers/
│       ├── workout/
│       │   ├── data/                      asset_catalog_repository.dart, firestore_workout_repository.dart, firestore_cardio_repository.dart, dtos/
│       │   ├── domain/                    entidades, repositories, session_status_resolver.dart, exercise_progress_calculator.dart, personal_record_detector.dart, cardio_calorie_calculator.dart
│       │   └── presentation/              screens/ (workout_select, session, exercise_log, session_summary, cardio_form, progress, exercise_history), widgets/ (muscle_group_card, wide_group_card, exercise_list_card, sets_table, rest_timer, add_exercise_sheet, instructions_sheet, progress_chart, stat_card, history_list, active_session_banner), providers/
│       ├── streak/
│       │   ├── domain/                    streak_calculator.dart, streak_milestone.dart
│       │   └── presentation/              providers/, widgets/ (streak_badge*, streak_card)
│       └── home/
│           └── presentation/              screens/home_screen.dart, widgets/ (calories_card, macro_ring, today_workout_card)
└── test/                                  espelha lib/ (§15)
```

\* `StreakBadge` é usado por `home` e `workout`: pela regra de promoção (§12.2), ele vive em `core/design_system/widgets` como `BeeStreakBadge`.

**Migração do código atual:**

| Arquivo atual | Destino |
|---|---|
| `lib/screens/login_screen.dart` | `features/auth/presentation/screens/login_screen.dart`, reescrita com `BeeTextField`/`BeeButton`, senha ≥ 8 e navegação por go_router |
| `lib/screens/home_screen.dart` | `features/home/presentation/screens/home_screen.dart` (lista de grupos removida dali) |
| `lib/screens/muscle_group_screen.dart` | `features/workout/presentation/screens/workout_select_screen.dart` (multisseleção, dados do catálogo) |
| `lib/core/widgets/muscle_group_card.dart` | `features/workout/presentation/widgets/muscle_group_card.dart` (mantém o feedback de toque; ganha o estado selecionado) |
| `lib/core/widgets/button_default.dart` + `button_icon.dart` | **substituídos** por `BeeButton` (remover) |
| `lib/core/widgets/exercise_card.dart` | **substituído** por `features/home/.../today_workout_card.dart` (remover) |
| `lib/models/muscle_group_model.dart` | **substituído** pela entidade `MuscleGroup` do domínio (remover) |
| `test/widget_test.dart` | **substituído** (referencia `PreviewApp`, que não existe) |

---

## 9. Gerenciamento de estado

**Riverpod com geração de código** (`riverpod_annotation` + `riverpod_generator`).

| Tipo de estado | Ferramenta |
|---|---|
| Repositórios e serviços | `@Riverpod(keepAlive: true)` funcional |
| Leitura reativa do Firestore | provider funcional que retorna `Stream<T>` (ex.: `mealsOfDayProvider(DateTime day)`, `activeSessionProvider`, `userProfileProvider`) |
| Derivados (cálculos) | provider funcional que observa outros (ex.: `effectiveCalorieGoalProvider`, `todayTotalsProvider`, `currentStreakProvider`, `exerciseProgressProvider(exerciseId, metric, period)`) |
| Ações e formulários com regra | `@riverpod class … extends _$…` (`AsyncNotifier`/`Notifier`), ex.: `MealFormController`, `SignupController`, `ActiveSessionController`, `CardioFormController`, `EditProfileController` |
| Estado efêmero de UI (foco, animação, controllers de texto) | `StatefulWidget` local |

**Padrões obrigatórios:**
- Telas consomem `AsyncValue` com `.when(data:, loading:, error:)` usando `BeeLoading`/`BeeErrorState`.
- Notifiers de ação expõem `AsyncValue<void>` (ou de estado) para o botão mostrar loading e a tela reagir ao erro com `ref.listen` → SnackBar.
- O **"agora"** vem de um provider `clockProvider` (sobrescrito nos testes), nunca de `DateTime.now()` espalhado pela lógica.
- Providers que dependem do usuário observam `authStateProvider`; ao sair, são descartados/invalidados.
- `ref.watch` no `build`, `ref.read` em callbacks. `ref.listen` para efeitos colaterais (navegação, SnackBar).

---

## 10. Dados

### 10.1 Firestore: coleções e campos

| Caminho | Conteúdo | Quantidade |
|---|---|---|
| `users/{uid}` | perfil | 1 por usuário |
| `users/{uid}/refeicoes/{id}` | refeição | várias |
| `users/{uid}/sessoes/{id}` | sessão de musculação **finalizada** | várias |
| `users/{uid}/cardio/{id}` | registro de cardio | várias |
| `users/{uid}/estado/sessaoAtiva` | sessão **em andamento** | no máx. 1 |

**`users/{uid}`**

| Campo | Tipo | Observação |
|---|---|---|
| `nome` | string | |
| `email` | string | cópia do Auth, para exibição |
| `sexo` | string | `feminino` \| `masculino` |
| `idade` | int | |
| `pesoKg` | double | |
| `alturaCm` | int | |
| `nivelAtividade` | string | `sedentario` \| `leve` \| `moderado` \| `alto` \| `muitoAlto` |
| `objetivo` | string | `emagrecer` \| `manter` \| `ganharMassa` |
| `metaKcalCalculada` | int | |
| `metaKcalManual` | int? | |
| `lembreteAtivo` | bool | padrão `false` até o usuário ligar |
| `lembreteHorario` | string | `"HH:mm"`, padrão `"18:00"` |
| `criadoEm` | timestamp | "Membro desde" |
| `atualizadoEm` | timestamp | |

**`refeicoes/{id}`**

| Campo | Tipo | Observação |
|---|---|---|
| `tipo` | string | `cafe` \| `almoco` \| `lanche` \| `jantar` \| `outros` |
| `dataHora` | timestamp | ≤ agora |
| `itens` | array\<map\> | `{nome: string, gramas: double, kcal: double, proteina: double, carbo: double, gordura: double, origem: 'ia'\|'manual'}` |
| `totais` | map | `{kcal, proteina, carbo, gordura}`, sempre = soma dos itens |
| `origem` | string | `texto` \| `foto` \| `manual` |
| `criadoEm` / `atualizadoEm` | timestamp | |

**`sessoes/{id}`**

| Campo | Tipo | Observação |
|---|---|---|
| `inicio` / `fim` | timestamp | |
| `grupos` | array\<string\> | ids dos grupos |
| `exercicios` | array\<map\> | `{exercicioId: string, series: array<{reps: int, cargaKg: double}>}` (só as séries feitas) |
| `volumeTotal` | double | |
| `recordes` | array\<string\> | ids de exercícios com recorde nesta sessão |
| `exercicioIds` | array\<string\> | redundante, para consultas `array-contains` no Progresso |

**`cardio/{id}`**

| Campo | Tipo |
|---|---|
| `modalidade` | string (id da modalidade) |
| `dataHora` | timestamp |
| `duracaoMin` | int |
| `distanciaKm` | double? |
| `kcalEstimadas` | int |

**`estado/sessaoAtiva`**: como `sessoes`, **sem** `fim`, `volumeTotal`, `recordes` e `exercicioIds`. As séries têm `feita: bool` (inclui as não feitas e os valores digitados). Campo extra: `ultimaSerieEm: timestamp?`. É apagado ao finalizar ou descartar.

**Consultas previstas:** refeições por intervalo de `dataHora` (dia/semana, Home); sessões e cardio por intervalo de data (Home, streak); sessões `where exercicioIds array-contains X orderBy inicio` (Progresso, "anterior", "última vez", recorde). Se o Firestore pedir índice composto, o link do erro é registrado no `firestore.indexes.json`.

### 10.2 Regras de segurança (`firestore.rules`)

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{uid}/{document=**} {
      allow read, write: if request.auth != null && request.auth.uid == uid;
    }
  }
}
```
O documento `users/{uid}` em si também é coberto pela regra acima.

### 10.3 Catálogo empacotado (`assets/catalog/catalog.json`)

**Esquema:**
```json
{
  "versao": 1,
  "grupos": [
    { "id": "peito", "nome": "Peito", "icone": "assets/icons/peito.svg", "ordem": 1 }
  ],
  "exercicios": [
    {
      "id": "supino_reto",
      "nome": "Supino reto",
      "grupoId": "peito",
      "musculos": ["Peitoral", "Tríceps"],
      "series": 4,
      "repsMin": 8,
      "repsMax": 10,
      "ateFalha": false,
      "instrucoes": ["Deite no banco…", "Desça a barra até…"],
      "imagem": null
    }
  ],
  "cardio": [
    { "id": "corrida", "nome": "Corrida", "met": 9.8 }
  ]
}
```
- Grupos: `peito`, `costas`, `pernas`, `ombros`, `bracos`, `abdomen` (Cardio é tratado à parte).
- **Lista de exercícios: o Claude Code propõe uma lista padrão** (~6 por grupo, com prescrição, músculos e instruções curtas em pt-BR) **e para para revisão do desenvolvedor antes de usá-la** (Fase 2).
- **Imagens:** as do Figma **não serão usadas** (vieram de busca na web, sem licença). No MVP, `imagem: null` → miniatura placeholder com o **ícone SVG do grupo** sobre fundo `primarySoft`. O campo já existe para trocar por `.webp` licenciadas depois, sem mudar código.
- Ícones: usar os SVGs existentes (`biceps.svg` para Braços). **`abdomen.svg` não existe**: usar um placeholder com ícone Material até o desenvolvedor fornecer o SVG. Registrar como pendência no relatório da fase.

### 10.4 Integração com a IA (Claude Sonnet 5.5)

**Decisão do MVP:** chamada **direta** do app para a API da Anthropic (sem servidor intermediário), aceitando que a chave fica no binário. Antes de qualquer publicação aberta, migrar para um proxy (Cloud Functions). Ver §17.

**Requisição** (`http`, `POST https://api.anthropic.com/v1/messages`, timeout de 30 s):
- Headers: `x-api-key: <ANTHROPIC_API_KEY>`, `anthropic-version: 2023-06-01`, `content-type: application/json`.
- `model: "claude-sonnet-5-5"`, `max_tokens: 4096`, `output_config: {"effort": "low"}`. Sem `temperature` (o modelo rejeita valores diferentes do padrão).
- **Saída estruturada por tool use:** uma ferramenta `registrar_estimativa` com `input_schema` (abaixo), `"strict": true` e `tool_choice: {"type": "auto"}` (o modelo rejeita forçar a ferramenta com `"tool"`/`"any"`; o prompt de sistema manda sempre chamá-la). O app lê `content[].input` do bloco `tool_use`.
- Foto: bloco `{"type":"image","source":{"type":"base64","media_type":"image/jpeg","data":"…"}}` seguido de um bloco de texto com a instrução. Texto: só o bloco de texto.

**`input_schema` da ferramenta:**
```json
{
  "type": "object",
  "properties": {
    "eh_comida": { "type": "boolean" },
    "itens": {
      "type": "array",
      "items": {
        "type": "object",
        "properties": {
          "nome":     { "type": "string" },
          "gramas":   { "type": "number" },
          "kcal":     { "type": "number" },
          "proteina": { "type": "number" },
          "carbo":    { "type": "number" },
          "gordura":  { "type": "number" }
        },
        "required": ["nome", "gramas", "kcal", "proteina", "carbo", "gordura"]
      }
    },
    "observacao": { "type": "string" }
  },
  "required": ["eh_comida", "itens"]
}
```

**System prompt** (constante em `features/meals/data/`):
```
Você é um nutricionista que estima a composição de refeições para um app brasileiro de dieta e treino.
Regras:
- Responda SEMPRE chamando a ferramenta registrar_estimativa. Nunca responda em texto livre.
- Considere a culinária e as porções típicas do Brasil (ex.: arroz branco cozido, feijão carioca, pão francês, cuscuz, tapioca, açaí).
- Separe a refeição em itens individuais, com nomes curtos em português.
- Estime as gramas de cada item. Se o usuário informar quantidade ou medida caseira (ex.: "2 colheres de arroz", "1 concha de feijão"), converta para gramas.
- Use valores nutricionais de referência para o alimento no estado em que é consumido (cozido, frito etc.).
- kcal, proteina, carbo e gordura são para a quantidade estimada do item, em kcal e gramas, com no máximo 1 casa decimal.
- Se a imagem ou o texto não contiver comida ou bebida, retorne eh_comida = false e itens vazio.
- Se houver incerteza relevante (ex.: molho não identificado), faça a melhor estimativa e explique em observacao, em até 1 frase.
```
**Mensagem do usuário:**
- Texto: `Refeição descrita pelo usuário: "<texto>"`.
- Foto: `Estime os alimentos desta foto de refeição.`

**Validação da resposta no app:** `eh_comida == false` → `AiException(semComida)` ("Não identificamos alimentos. Tente outra foto ou descreva a refeição."); números negativos ou não numéricos, ou `itens` vazio com `eh_comida == true` → `AiException(respostaInvalida)`. Arredondar gramas para inteiro e o restante para 1 casa decimal.

### 10.5 Segredos

- A chave **nunca** aparece em código-fonte, testes, logs ou commits.
- Ela entra **só na compilação**: `flutter run --dart-define-from-file=env.json` (o mesmo vale para build e para o launch config da IDE).
- `env.json` (`{"ANTHROPIC_API_KEY": "sk-ant-..."}`) fica no **`.gitignore`**. O repositório versiona apenas `env.example.json` com `"ANTHROPIC_API_KEY": ""`.
- `core/config/env.dart` lê `const String.fromEnvironment('ANTHROPIC_API_KEY')`. Se estiver vazia, a análise por IA mostra "Análise indisponível: chave da API não configurada" e o resto do app funciona (inclusive o item manual).
- Usar uma chave **exclusiva** do BeeFit com **limite de gasto** no console da Anthropic (ação do desenvolvedor).
- `firebase_options.dart`, `google-services.json` e `GoogleService-Info.plist` não são segredos (a proteção vem das regras do Firestore) e podem ser versionados (o repositório é privado).

---

## 11. Design system

> Fonte: estilos e componentes do Figma (telas de Treino como referência, decisão D6). Valores extraídos do JSON em `docs/design/figma_fluxo_inicial.json`.

### 11.1 Cores (`AppColors`)

| Token | Hex | Uso |
|---|---|---|
| `primary` | `#0066CC` | botões principais, seleção, links, ícones ativos, gráfico (escurecido do `#0A84FF` do Figma para contraste AA, P18) |
| `onPrimary` | `#FFFFFF` | texto e ícones sobre a primária |
| `primarySoft` | `#E7F3FF` | fundo de ícone, campo da série atual, chip selecionado |
| `success` | `#30D158` | série concluída, botão "+ Exercício"/"Adicionar exercício", ícones e barras |
| `successText` | `#1E7B34` | texto verde sobre fundo claro: delta positivo (contraste AA, P18) |
| `highlight` | `#FFD60A` | streak, recorde, timer de descanso, último ponto do gráfico |
| `onHighlight` | `#000000` | texto sobre o amarelo |
| `textPrimary` | `#000000` | títulos e valores |
| `textSecondary` | `#6C6C70` | subtítulos, legendas, rótulos inativos |
| `textTertiary` | `#C4C4C9` | placeholders, "–" |
| `border` | `#ECECEF` | borda de cards e campos |
| `divider` | `#D5D8DE` | divisores, trilhos (progresso, anéis) |
| `surface` | `#FFFFFF` | fundo de telas e cards |
| `surfaceMuted` | `#F9F9F9` | fundo de controle segmentado, áreas agrupadas |
| `error` | erro do M3 (`#B3261E`) | erros de campo, ação destrutiva |

O `ColorScheme` M3 é **montado à mão** com esses valores (`primary`, `onPrimary`, `secondary = success`, `tertiary = highlight`, `surface`, `onSurface = textPrimary`, `onSurfaceVariant = textSecondary`, `outline = border`, `outlineVariant = divider`, `error`). **Não usar `ColorScheme.fromSeed`.**

### 11.2 Tipografia (`AppTypography`)

Fonte única **Poppins** (pesos 400/500/600/700), empacotada em `assets/fonts`. Os tokens recebem os nomes dos estilos do Figma:

| Token | Tamanho / peso / altura de linha | Uso |
|---|---|---|
| `screenTitle` (Tela/Titulo) | 28 / 700 / 34 | títulos grandes ("Treinos", "Vamos começar") |
| `appTitle` | 32 / 700 / 38 | "BeeFit" na Home |
| `headerTitle` (Header/Titulo) | 18 / 600 / 22 | título do `BeeHeader` |
| `headerSubtitle` (Header/Subtitulo) | 12,5 / 400 / 16 | subtítulo do `BeeHeader` |
| `screenSubtitle` (Tela/Subtitulo) | 14 / 400 / 20 | subtítulo de tela |
| `cardTitle` (Cartao/Nome) | 17 / 600 / 21 | nome em cards de grupo |
| `cardSubtitle` (Cartao/Subtitulo) | 12 / 400 / 17 | "6 exercícios" |
| `listTitle` (Lista/Nome) | 15 / 600 / 19 | nome de exercício na lista |
| `body` | 15 / 400 / 21 | texto corrido, itens de refeição |
| `bodySmall` | 13 / 400 / 18 | textos auxiliares |
| `button` (Botao/Rotulo) | 16 / 600 / 24 | rótulo de botão |
| `fieldLabel` (Campo/Rotulo) | 13 / 500 / 18 | rótulo de campo |
| `fieldInput` (Campo/Entrada) | 15 / 400 / 21 | texto digitado |
| `fieldSuffix` (Campo/Sufixo) | 14 / 500 / 20 | "kg", "cm", "anos" |
| `sectionTitle` (Secao/Titulo) | 16 / 600 / 24 | "Últimos treinos", "Refeições registradas" |
| `sectionLink` (Secao/Link) | 13 / 600 / 20 | "Ver tudo" |
| `tableHeader` (Tabela/Cabecalho) | 12 / 500 / 17 | cabeçalho da tabela de séries |
| `tableNumber` (Tabela/Numero) | 18 / 600 / 22 | valores de reps/carga |
| `bigNumber` (Numero/Grande) | 34 / 700 / 37 | valor do card de estatística |
| `bigNumberUnit` (Numero/Unidade) | 16 / 600 / 22 | unidade ao lado do valor |
| `chip` (Chip/Rotulo) | 11,5 / 500 / 16 | tags |
| `badge` (Badge/Rotulo) | 11,5 / 600 / 16 | recorde, streak |
| `timer` (Timer/Valor) | 13,5 / 600 / 17 | timer de descanso |
| `caption` | 11 / 500 / 16 | legendas pequenas |
| `navLabel` / `navLabelActive` | 11 / 500 e 11 / 600 | barra inferior |

O `TextTheme` do M3 é mapeado a partir desses tokens. Os widgets usam os tokens (ou o `TextTheme` mapeado), **nunca** `TextStyle` literal.

### 11.3 Espaçamento, raios, sombras, ícones

- **`AppSpacing`:** `xxs 4 · xs 6 · sm 8 · md 10 · lg 12 · xl 16 · xxl 20 · xxxl 24`. Margem lateral das telas = **20** (`screenPadding`). Gap entre cards = 12–16.
- **`AppRadius`:** `sm 8` (chips) · `md 12` (campos, ícones, botões de ação) · `lg 16` (cards) · `xl 20` (cards de grupo) · `pill 999` (badges, botões circulares, segmentado).
- **`AppShadows`:** `card` = `#122D58` a 10%, blur 16, offset 0 · `subtle` = `#000000` a 12%, blur 3, offset (0, 1).
- **Ícones:** Material Symbols (estilo *rounded*) para a UI; SVG (`flutter_svg`) para os grupos musculares. Tamanhos 20 / 24.
- **Logo:** widget `BeeLogo` (placeholder textual "BeeFit" na cor primária) usado em **Splash e Login**. Quando o logo existir, troca-se **só** esse widget e os ícones nativos do app.

### 11.4 Tema

- `app/theme/app_theme.dart` gera um `ThemeData(useMaterial3: true)` com o `ColorScheme` e o `TextTheme` acima, `scaffoldBackgroundColor: surface` e os temas de componentes (`elevatedButtonTheme`, `inputDecorationTheme`, `bottomSheetTheme` com raio 20 no topo, `snackBarTheme` flutuante, `dialogTheme`, `datePickerTheme`/`timePickerTheme` com a primária).
- **Apenas o tema claro** no MVP.

### 11.5 Diretrizes de redesenho (Home, Refeições, Perfil: DS4)

Mantêm o conteúdo e a hierarquia dos frames do Figma, mas:
- usam Poppins e os tokens acima (saem Inter, bordas pretas finas e linhas divisórias soltas);
- cards = `BeeCard` (fundo branco, borda `border`, raio 16, sombra `card`);
- Perfil: os blocos chapados amarelo/azul viram `BeeCard`s brancos. O destaque vem de um ícone/círculo na cor (`primary` para a meta, `highlight` para a sequência) e do número em `bigNumber`;
- títulos de tela com `BeeScreenTitle` (como "Treinos"), na mesma posição em todas as abas.

### 11.6 Estados, feedback e responsividade

- **Loading:** `BeeLoading` (centralizado) para tela; botão com `loading: true` para ação; o card de resultado da refeição tem um estado próprio de análise.
- **Vazio:** `BeeEmptyState` (ícone, título, mensagem, ação opcional). Obrigatório em: Histórico do dia, Home sem treino, Progresso sem dados, bottom sheet de adicionar exercício sem itens.
- **Erro:** `BeeErrorState` com "Tentar novamente" para carregamento; SnackBar para ação.
- **Sucesso:** SnackBar curto ("Refeição registrada", "Cardio registrado", "Dados atualizados").
- **Interação:** ripple/escala nos cards (o `MuscleGroupCard` atual já faz), haptic leve ao marcar série (`HapticFeedback.lightImpact`).
- **Responsividade:**
  - nenhum posicionamento absoluto vindo do Figma: Column/Row/Flex/Grid com `Expanded`/`Flexible`;
  - conteúdo rolável (`SingleChildScrollView`/`CustomScrollView`) com o **botão principal fixo no rodapé** (área segura + acima do teclado);
  - `SafeArea` em todas as telas;
  - formulários: `TextInputAction.next` entre campos, `scrollPadding` para o teclado não cobrir, toque fora fecha o teclado;
  - grade de grupos: 2 colunas (< 600 px) e 3 colunas (≥ 600 px);
  - textos com `maxLines` + `ellipsis` em nomes longos; suporte a escala de texto até 1,3×;
  - linha de tipos de refeição com rolagem horizontal;
  - testar em 360×640, 393×852 e 430×932.

### 11.7 Localização

- `MaterialApp.router` com `locale: Locale('pt', 'BR')`, `supportedLocales` [pt_BR] e `GlobalMaterialLocalizations`/`GlobalWidgetsLocalizations`/`GlobalCupertinoLocalizations` (pickers em pt-BR, 24h).
- `intl` inicializado com `pt_BR` (`initializeDateFormatting`).
- Formatadores centralizados em `core/utils/formatters.dart`: `formatKg(62.5) → "62,5 kg"`, `formatKcal(1850) → "1.850 kcal"`, `formatDate → "28/09/2026"`, `formatShortDate → "28 set"`, `formatTime → "08:40"`, `formatDuration → "1h 05min"` / `"01:12"`.
- Textos de interface em pt-BR, direto nos widgets (sem arquivo ARB no MVP). Corrigir: "muscalares" → "musculares", "Appname" → "BeeFit", Mo/Tu… → S T Q Q S S D, Date/Time → Data/Hora.

---

## 12. Catálogo de widgets reutilizáveis

### 12.1 Globais: `lib/core/design_system/widgets/` (prefixo `Bee`)

| Widget | Origem no Figma | API (parâmetros principais) | Usado em |
|---|---|---|---|
| `BeeButton` | Botão (Primário/Secundário), "Botão de ação", "Botão Iniciar treino" | `label`, `onPressed`, `variant` (`primary`/`success`/`secondary`/`text`/`destructive`), `icon?`, `loading`, `expand` (padrão true). Altura 54, raio 12. | quase todas |
| `BeeIconButton` | Botão de ícone (voltar circular) | `icon`, `onPressed`, `semanticLabel`, `size` | headers |
| `BeeHeader` | Cabeçalho do exercício | `title`, `subtitle?`, `showBack` (padrão true; usa `context.pop()`), `onBack?`, `trailing?` | T03–T05, T13, T14, T16–T19, T21, T22 |
| `BeeScreenTitle` | Títulos grandes | `title`, `subtitle?`, `trailing?` (ex.: streak badge, ícone de progresso) | T06, T07, T12, T20 |
| `BeeCard` | card base | `child`, `padding`, `onTap?`, `selected` (borda e fundo primários), `color?` | todas |
| `BeeTextField` | Campo de texto (Vazio/Foco/Preenchido) | `label`, `hint?`, `controller`, `suffixText?`, `keyboardType`, `obscure` (com olho), `validator`, `textInputAction`, `onSubmitted`, `inputFormatters` | auth, perfil, refeição, cardio |
| `BeeSegmentedControl<T>` | Controle segmentado (Normal/Compacto) e o de 2 opções | `options: Map<T,String>`, `selected`, `onChanged`, `size` (`normal`/`compact`) | sexo, progresso, período |
| `BeeChip` | Chip de tag | `label`, `selected?`, `onTap?` | tags de músculo, seleção de modalidade |
| `BeeBadge` | Badge de recorde | `label`, `icon?`, `color` (`highlight` padrão) | recorde, "Recorde" no histórico |
| `BeeStreakBadge` | Streak | `days` (ícone de fogo + número, fundo amarelo) | T06, T12 |
| `BeeStepIndicator` | Indicador de passos | `total`, `current` | cadastro |
| `BeeSegmentedProgress` | Barra de progresso do treino | `segments: List<SegmentState>` (`done`/`current`/`pending`) | T14 |
| `BeeSectionHeader` | Cabeçalho de seção | `title`, `actionLabel?`, `onAction?` | Progresso, Histórico, Sessão |
| `BeeBottomNav` | Barra de navegação | `currentIndex`, `onTap` (4 itens fixos: Início, Refeições, Treinos, Perfil) | shell |
| `BeeOptionCard` | Cartão de objetivo / tipo de refeição | `title`, `subtitle?`, `icon?`, `selected`, `onTap` | objetivo, nível de atividade, tipo de refeição, modalidade |
| `BeeLoading` | — | `message?` | todas |
| `BeeEmptyState` | — | `icon`, `title`, `message?`, `actionLabel?`, `onAction?` | listas |
| `BeeErrorState` | — | `message`, `onRetry` | todas |
| `BeeConfirmDialog` | — | função `showBeeConfirmDialog(context, title, message, confirmLabel, cancelLabel, destructive) → Future<bool>` | descartes, exclusões, sair |
| `showBeeSnackBar` | — | `(context, message, {type: info/success/error, actionLabel, onAction})` | ações |
| `BeeLogo` | "app logo" | `size` | T01, T02 |

**Regras dos globais:**
- Não conhecem regra de negócio, provider nem rota (exceto `BeeHeader` usar `context.pop()` como padrão do voltar).
- Personalização **por parâmetro** dentro da identidade visual: variantes nomeadas, sem `color`/`fontSize` livres que quebrem o padrão (exceção: `BeeCard.color` e `BeeBadge.color` limitados a tokens).
- Cada um tem widget test (§15).

### 12.2 Específicos de feature e regra de promoção

Ficam em `features/<feature>/presentation/widgets/`:

| Feature | Widgets |
|---|---|
| auth | `SignupStep1Form`, `PasswordField` (se não couber no `BeeTextField`) |
| profile | `ProfileForm` (dados corporais, reutilizado por T05 e T21), `ActivityLevelSelector`, `GoalSelector`, `ProfileHeaderCard`, `CalorieGoalCard` |
| meals | `MealTypeSelector`, `AnalysisResultCard`, `MealItemsSheet`, `ManualItemForm`, `PhotoSourceSheet`, `MealCard`, `WeekStrip` |
| workout | `MuscleGroupCard` (atual, + estado selecionado), `WideGroupCard` (Cardio), `ActiveSessionBanner`, `ExerciseListCard` (Pendente/Em andamento/Concluído), `SetsTable`/`SetRow`, `RestTimer`, `ExerciseInfoCard`, `AddExerciseSheet`, `InstructionsSheet`, `ExercisePicker`, `ProgressChart`, `StatCard`, `HistoryList`/`HistoryRow`, `SummaryStats` |
| streak | `StreakCard`, `MilestoneRow` |
| home | `CaloriesCard`, `MacroRing`, `TodayWorkoutCard` |

**Regra de promoção:** um widget só vai para `core/design_system/widgets` quando for usado por **2 ou mais features**. Antes de criar um widget, verificar se já existe um global que resolva com parâmetros. **É proibido duplicar componente entre telas.**

---

## 13. Bibliotecas e dependências

Usar as **versões estáveis mais recentes** compatíveis com o SDK do projeto no momento da Fase 0 e registrar as versões no relatório.

| Pacote | Tipo | Para quê | Justificativa |
|---|---|---|---|
| `flutter_riverpod` | dep | estado + DI | decisão D4 |
| `riverpod_annotation` | dep | anotações dos providers | geração de código (A3) |
| `go_router` | dep | navegação | mantido pelo time do Flutter; `StatefulShellRoute` e redirect central |
| `firebase_core`, `firebase_auth`, `cloud_firestore` | dep | backend | oficiais (D2) |
| `http` | dep | chamada à API da Anthropic | mínimo necessário para um único endpoint REST |
| `image_picker` | dep | câmera e galeria | oficial; já redimensiona e comprime |
| `fl_chart` | dep | gráfico do Progresso | gráfico de linha com área, como no Figma |
| `flutter_local_notifications` | dep | lembrete diário | padrão para notificações locais |
| `timezone`, `flutter_timezone` | dep | agendar em horário local | exigidos pelo `zonedSchedule` |
| `intl` | dep | formatação pt-BR | padrão |
| `flutter_localizations` (SDK) | dep | widgets/pickers em pt-BR | padrão |
| `flutter_svg` | dep | ícones SVG | já está no projeto |
| `freezed_annotation`, `json_annotation` | dep | anotações de modelos | geração de código |
| `build_runner`, `freezed`, `json_serializable`, `riverpod_generator` | dev | geração de código | menos boilerplate, `copyWith`/igualdade/JSON seguros |
| `mocktail` | dev | mocks em testes | sem geração de código |
| `flutter_lints` | dev | lints | já está no projeto |

**Proibidas sem aprovação explícita:** `dio`, `get_it`, `hive`, `sqflite`, `shared_preferences`, `google_fonts`, `cached_network_image`, `bloc`/`flutter_bloc`, `provider`, `getx`, `cloud_functions`, `firebase_storage`. Qualquer dependência fora desta tabela precisa de aprovação antes de ser adicionada.

---

## 14. Regras de implementação

1. **Seguir esta spec.** Ambiguidade, lacuna ou conflito → **parar e perguntar**. Não inventar regra de negócio, tela, rota ou dependência.
2. **Nada literal de design** em telas/widgets: cores, tamanhos de fonte, raios, sombras e espaçamentos vêm dos tokens (§11).
3. **Nada de string de rota literal**: usar `AppRoutes`.
4. **Nada de `DateTime.now()` em lógica**: usar `clockProvider`.
5. **Nada de Firebase/HTTP na presentation**: só via providers de repositório.
6. **Domain é Dart puro.**
7. Widgets: `const` sempre que possível; um widget público por arquivo; arquivos `snake_case.dart`; widgets privados (`_Nome`) só para pedaços locais da tela.
8. Telas pequenas e legíveis: quebrar `build` grande em widgets da feature, não em métodos `_buildX` longos.
9. Identificadores de código em **inglês** (padrão do repositório); textos de interface em **pt-BR**; campos do Firestore conforme §10.1 (pt-BR), mapeados nos DTOs.
10. Todo número exibido passa pelos formatadores de §11.7.
11. Toda ação assíncrona tem loading, sucesso e erro tratados (RNF09).
12. Acessibilidade: `semanticLabel` em ícones de ação, alvos ≥ 44 px, sem informação só por cor (status de série tem ícone).
13. Migração incremental: código antigo removido apenas quando o substituto estiver funcionando; nunca deixar import quebrado.
14. **Git:** o agente **nunca** executa comandos que alterem o repositório (`add`, `commit`, `push`, `reset`, `checkout`, `stash`, `rebase`, `merge`, `tag`). Leitura (`status`, `diff`, `log`) é permitida. Ver o `CLAUDE.md`.
15. **Segredos:** §10.5.

---

## 15. Estratégia de testes

| Nível | O quê | Ferramentas | Obrigatoriedade |
|---|---|---|---|
| Unitário: domínio | `CalorieGoalCalculator` (M/F, os 5 fatores, os 3 objetivos, piso, arredondamento), `MacroGoalCalculator`, `MealTypeResolver` (limites 09:59/10:00/14:59/15:00/17:59/18:00), `MealItemScaler`, `StreakCalculator` (hoje com/sem registro, buraco ontem, virada de mês, fuso), `ExerciseProgressCalculator` (carga/reps/volume, delta, períodos), `PersonalRecordDetector`, `SessionStatusResolver`, `CardioCalorieCalculator` | `flutter_test` | **Obrigatório, 100% das regras do §4** |
| Unitário: data | DTOs ↔ entidades (incluindo enums e `Timestamp`); parser da resposta da IA (válida, `eh_comida=false`, números inválidos, JSON quebrado); mapeadores de erro | `flutter_test`, `mocktail` (`http.Client` mockado) | Obrigatório |
| Providers | `ActiveSessionController` (iniciar, marcar série, adicionar exercício filtrado por grupo, finalizar com/sem séries, descartar), `MealFormController` (analisar, substituir, salvar, validar futuro), `SignupController` (e-mail em uso volta ao passo 1) | `ProviderContainer` + overrides com fakes/mocks | Obrigatório |
| Widget | Todos os `Bee*` globais (variantes e estados); telas Login, Cadastro (2 passos), Sessão e Registro de séries (loading/erro/vazio/dados) | `flutter_test` com `ProviderScope(overrides)` e `MaterialApp.router` de teste | Obrigatório |
| Navegação | Redirect (sem login → `/login`; logado → `/inicio`; sem perfil → `/cadastro/dados`); voltar na raiz das abas → Início; `PopScope` de descarte na T08 | widget test com GoRouter real | Obrigatório |
| Integração/e2e, golden | — | — | **Fora do MVP** |

- `test/` espelha `lib/`. Os fakes de repositório ficam em `test/fakes/`.
- Nenhum teste acessa Firebase ou a rede de verdade.
- **Critério de toda fase:** `dart run build_runner build --delete-conflicting-outputs` sem erro, `flutter analyze` com **0 issues** e `flutter test` **100% verde**.

---

## 16. Plano de desenvolvimento incremental

Cada fase termina com: (1) o checklist de aceitação cumprido, (2) `build_runner` + `analyze` + `test` verdes, (3) **relatório da fase** com o que foi feito, as pendências e a **sugestão de commit** (formato no `CLAUDE.md`). **Não iniciar a fase seguinte sem o "ok" do desenvolvedor.**

### Fase 0: Fundação
**Escopo:** renomear o pacote para `bee_fit` (pubspec, imports, `applicationId`/bundle id: confirmar os ids com o desenvolvedor antes de alterar); dependências da §13; estrutura de pastas da §8; tokens, tema e Poppins; `BeeButton`, `BeeCard`, `BeeHeader`, `BeeScreenTitle`, `BeeBottomNav`, `BeeLoading`/`BeeEmptyState`/`BeeErrorState`, `BeeLogo`; GoRouter com o shell de 4 abas e **telas placeholder** para todas as rotas da §5.1; regra de voltar das abas; localização pt-BR; `env.example.json` + `.gitignore` + `core/config/env.dart`; remover o teste quebrado e criar os testes dos widgets globais.
**Aceite:**
- [ ] O app abre e navega pelas 4 abas; a pilha de cada aba é preservada; tocar na aba ativa volta à raiz; voltar na raiz de uma aba ≠ Início → Início.
- [ ] Todas as rotas da §5.1 existem (placeholders), com e sem barra inferior conforme a spec.
- [ ] Nenhuma cor, fonte ou raio literal fora dos tokens.
- [ ] `env.json` está no `.gitignore`; existe `env.example.json`.
- [ ] analyze 0 issues; testes verdes.

### Fase 1: Auth, Cadastro e Perfil básico
**Pré-requisito do desenvolvedor:** projeto Firebase criado e `flutterfire configure` rodado (§18).
**Escopo:** T01–T05 completas; `AuthRepository`/`ProfileRepository`; `CalorieGoalCalculator`/`MacroGoalCalculator`; redirect da §5.2; T20 com dados reais (sem ações de edição) e "Sair da conta"; `firestore.rules`.
**Aceite:**
- [ ] Criar conta (2 passos) grava `users/{uid}` com metas corretas e abre a Home.
- [ ] E-mail já em uso volta ao passo 1 com o erro no campo, com os dados preservados.
- [ ] Login com senha < 8 é bloqueado na validação; erros do Firebase em pt-BR.
- [ ] Esqueci a senha envia o e-mail e mostra a mensagem neutra.
- [ ] Depois de logado não há como voltar ao Login; depois de sair não há como voltar ao app.
- [ ] Descarte do passo 1 pede confirmação quando há campo preenchido.
- [ ] Testes unitários da meta e dos macros, e testes de widget das telas de auth.

### Fase 2: Treino (catálogo e sessão)
**Escopo:** **propor o `catalog.json` e aguardar a revisão do desenvolvedor**; `AssetCatalogRepository`; T12 (multisseleção, banner), T13, T14 (tabela, anterior, última vez, recorde, timer de descanso, instruções), T15, T16; sessão ativa no Firestore; finalizar/descartar.
**Aceite:**
- [ ] Selecionar Peito + Costas cria uma sessão "Peito + Costas" com 2 seções.
- [ ] Séries persistem ao fechar e reabrir o app no meio do treino.
- [ ] "+ Exercício" lista só os exercícios dos grupos da sessão que ainda não estão nela.
- [ ] "Anterior" e "Última vez" vêm da última sessão finalizada com o exercício.
- [ ] O timer de descanso reinicia a cada série marcada.
- [ ] Finalizar sem nenhuma série é bloqueado; com exercícios incompletos pede confirmação; grava só as séries feitas; o Resumo mostra duração, volume e recordes.
- [ ] Banner "Treino em andamento" na T12 e impossibilidade de iniciar outra sessão.
- [ ] Voltar da T13 não perde a sessão; o Resumo volta para a T12.

### Fase 3: Progresso e Cardio
**Escopo:** T17 (MET), T18 (métricas, períodos, gráfico, recorde, sem chevron), T19; entrada pelo ícone da T12 e pelo botão da T14.
**Aceite:**
- [ ] As kcal do cardio batem com MET × peso × tempo.
- [ ] O progresso mostra carga/reps/volume por sessão no período certo; o delta está correto; o badge "Recorde" fica na sessão certa.
- [ ] Progresso aberto pela T14 volta à T14; aberto pela T12 volta à T12.
- [ ] Estados vazios quando não há dados.

### Fase 4: Refeições
**Pré-requisito do desenvolvedor:** `env.json` com a chave da Anthropic.
**Escopo:** `AnthropicMealAnalysisRepository` (§10.4), T08/T09/T10/T11, T07 com a faixa da semana, setas e seletor de dia; excluir; origem/retorno da §6.
**Aceite:**
- [ ] Texto e foto retornam itens revisáveis; a foto não é salva em lugar nenhum.
- [ ] Ajuste de gramas recalcula proporcionalmente; item manual funciona sem IA.
- [ ] Erros da IA (sem comida, sem rede, sem chave) têm mensagem e saída.
- [ ] Tipo pré-selecionado pelo horário; "Outros" disponível; data futura bloqueada.
- [ ] Salvar volta para a origem (Home ou Histórico) com SnackBar.
- [ ] Descarte e alterações não salvas pedem confirmação.
- [ ] Excluir com confirmação.
- [ ] O Histórico navega por dias e semanas; os dias cumpridos aparecem preenchidos.

### Fase 5: Home e Streak
**Escopo:** `StreakCalculator`, `BeeStreakBadge`, T06 completa (calorias, macros, treino de hoje, estados), card de sequência e marcos no Perfil.
**Aceite:**
- [ ] O streak segue §4.6 em todos os casos de teste.
- [ ] A Home reflete na hora as refeições e os treinos registrados.
- [ ] "Registrar treino" troca para a aba Treinos (ou para a sessão ativa).

### Fase 6: Perfil completo e Lembretes
**Escopo:** T21 (editar, meta manual), T22, `NotificationService` (§4.9), permissões Android/iOS.
**Aceite:**
- [ ] Editar o peso recalcula a meta (se não for manual); a meta manual sobrescreve e pode ser revertida.
- [ ] O lembrete só dispara em dias sem registro; mudar o horário reagenda; sair cancela.
- [ ] Permissão negada é tratada.

### Fase 7: Polimento
**Escopo:** revisão de todos os estados (loading/vazio/erro), responsividade nas 3 resoluções, escala de texto 1,3×, acessibilidade, textos, desempenho (listas com builder, `const`), remoção de código morto.
**Aceite:**
- [ ] Nenhum overflow nas 3 resoluções nem com texto 1,3×.
- [ ] Toda tela tem os estados da §11.6.
- [ ] Checklist da §14 revisado arquivo por arquivo.

---

## 17. Fora do escopo do MVP (melhorias futuras)

| Item | Observação |
|---|---|
| **Proxy da IA (Cloud Functions + Blaze)** | **Obrigatório antes de publicar para uso geral**: tirar a chave do app |
| Acompanhamento por personal/nutricionista | nova persona e compartilhamento de dados |
| Login com Google/Apple | |
| Agenda / planos de treino | |
| Base nutricional externa | |
| Tela de detalhe de sessão | o chevron volta nas linhas do Progresso |
| Imagens licenciadas dos exercícios | o campo `imagem` do catálogo já está preparado |
| Logo definitivo | trocar o `BeeLogo` e os ícones nativos |
| Deep links, modo escuro, unidades imperiais | |
| Testes e2e e golden | |

---

## 18. Configuração manual (feita pelo desenvolvedor)

O agente **orienta**, mas não executa ações em contas externas:
1. **Firebase:** criar o projeto; ativar **Authentication → E-mail/senha**; criar o **Cloud Firestore**; instalar a FlutterFire CLI e rodar `flutterfire configure` (gera `firebase_options.dart` e os arquivos de plataforma); publicar o `firestore.rules`.
2. **Anthropic:** criar uma chave **exclusiva** do BeeFit com **limite de gasto**; criar `env.json` local (fora do Git).
3. **iOS:** `NSCameraUsageDescription` e `NSPhotoLibraryUsageDescription` no `Info.plist` (o agente edita o arquivo; o desenvolvedor confere os textos).
4. **Android:** permissão `POST_NOTIFICATIONS` e a configuração do `flutter_local_notifications` (o agente edita; o desenvolvedor testa em aparelho).
5. **Ícone `abdomen.svg`** e o futuro logo.
