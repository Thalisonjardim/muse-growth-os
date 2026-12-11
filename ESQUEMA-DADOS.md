# ESQUEMA-DADOS.md: Esquema dos dados do painel

## O que é este documento, em palavras simples

Este documento desenha como os dados do painel são guardados: cada lista tem um nome, cada item tem campos, e cada campo tem um tipo. É um documento técnico, para quem vai montar o painel. Os exemplos aqui são inventados, com uma marca fictícia, para mostrar o formato. Nenhum dado real da marca de exemplo está aqui.

## Configurações (settings)

Campos da identidade do painel. Começam com as respostas do questionário de `VARIAVEIS.md`.

| Campo | Tipo | O que é |
|---|---|---|
| handle | texto | Arroba do Instagram, sem @. Exemplo fictício: `marca.exemplo` |
| profileName | texto | Nome do perfil. Exemplo fictício: `Marca Exemplo` |
| bioLine | texto | Linha da bio do perfil |
| cta | texto | Sempre vazio. O CTA foi removido. |
| keyword | texto | Sempre vazio. A palavra-chave foi removida. |
| communityLink | texto | Sempre vazio. Não existe comunidade. |
| followerGoal | número | Meta de seguidores. Zero significa sem meta. |
| viewsGoal | número | Meta de views por semana. Zero significa sem meta. |
| postsPerWeek | número | Valor antigo, não usar. O ritmo é sem limite. |
| personRule | texto | Regra de quem cobre cada tema, com nomes e tons |
| rhythmRule | texto | Regra de ritmo: publicação sem limite, todo dia, várias vezes por dia |
| schedulerProvider | texto | Agendador configurado: `mlabs`, `woopsocial`, `outro` ou vazio |
| schedulerStatus | texto | Estado da conexão do agendador: `conectado`, `pendente` ou vazio |
| clickupIdeasListId | texto | Id da lista do ClickUp fonte de ideias. Vazio se não conectado. |
| clickupIdeasListName | texto | Nome da lista do ClickUp fonte de ideias |
| clickupIdeasListUrl | texto | Link da lista do ClickUp fonte de ideias |
| clickupEsteiraListId | texto | Id da lista do ClickUp que recebe as tarefas de gravação |
| clickupEsteiraListName | texto | Nome da lista do ClickUp que recebe as tarefas de gravação |
| clickupEsteiraListUrl | texto | Link da lista do ClickUp que recebe as tarefas de gravação |
| telegramBotToken | texto (segredo) | Token do robô do Telegram, criado no BotFather. Entra só pelo fluxo seguro da Muse, nunca em arquivo ou no chat. Vazio se não conectado. |
| telegramGroups | lista | Grupos e canais do Telegram ligados ao robô, cada um com `id` e `name`. Vazio se não conectado. |

## Automações (automations)

| Campo | Tipo | O que é |
|---|---|---|
| id | número | Identificador da automação |
| name | texto | Nome da automação |
| description | texto | Descrição curta do que ela faz |
| enabled | sim ou não | Ligada ou desligada |
| isSystem | sim ou não | Automação do sistema. As do sistema só ligam ou desligam, não apagam. |
| config | objeto | Configuração, que muda por automação. Ver exemplos abaixo. |

Automações do sistema, com a configuração de cada uma:

- Resposta a comentários com palavra-chave: `config` com `keyword`, `public_reply`, `dm_text` e `dm_link`, todos vazios, e `enabled` falso.
- DM de boas-vindas a seguidores novos: `config` com `message` (texto exato definido pelo dono) e `link` (vazio). Ligada.
- Story em toda publicação: `config` com `text` (exemplo fictício: "Novo no feed") e `link_label` (exemplo fictício: "Ver o post"). Ligada.
- Radar para o blog WordPress: `config` com `blog_url`, `category` e `status` (exemplo fictício: "Pendente de teste"). Desligada até a conexão e o teste passarem.
- Varredura do Radar a cada 4 horas, 6 vezes por dia: `config` com `cadence` (exemplo fictício: "4h"), por agendamento do próprio painel. O relatório semanal de segunda às 8h também é agendamento do painel.

## Carrosséis e posts (carousels)

| Campo | Tipo | O que é |
|---|---|---|
| id | número | Identificador do carrossel |
| title | texto | Título do post |
| caption | texto | Legenda completa, com palavras-chave de SEO e hashtags |
| status | texto | `rascunho`, `gerando`, `pronto`, `descartado` ou `publicado` |
| newsId | número ou vazio | Id da notícia do Radar que originou o post |
| newsPublishedAt | data | Data da notícia de origem |
| publishBy | data ou vazio | "Publicar até", sugestão da Muse, só leitura. Formato AAAA-MM-DD. |
| approvedAt | data e hora ou vazio | Dia e hora da aprovação. Vazio se ainda não aprovado. |
| linkedinText | texto | Versão em prosa para o LinkedIn. Vazio até ser gerada. |
| slides | lista | Slides em ordem, cada um com os campos abaixo |

### Slide (slide)

| Campo | Tipo | O que é |
|---|---|---|
| id | número | Identificador do slide |
| position | número | Posição no carrossel, a partir de 0 |
| keyword | texto | Palavra da pílula da seção. Vazio no último card. |
| title | texto | Título do slide. Pode ter quebra de linha. Nunca tem barra. Nunca tem travessão. |
| body | texto | Texto de apoio do slide, em conversa com o leitor |
| photoKey | texto ou vazio | Chave da foto no banco de fotos. Só a capa tem foto. |
| coverPerson | texto ou vazio | Pessoa da capa, na capa. Vazio nos outros slides. |

Exemplo fictício de carrossel, com 2 slides:

```json
{
  "id": 1,
  "title": "Exemplo de carrossel",
  "caption": "Legenda fictícia de exemplo, com palavras-chave de SEO.",
  "status": "rascunho",
  "newsId": 1,
  "newsPublishedAt": "2026-12-01",
  "publishBy": "2026-12-10",
  "approvedAt": null,
  "linkedinText": "",
  "slides": [
    {"id": 1, "position": 0, "keyword": "EXEMPLO", "title": "TÍTULO DE EXEMPLO", "body": "Subtítulo fictício de exemplo.", "photoKey": "photos/exemplo", "coverPerson": "Pessoa Exemplo"},
    {"id": 2, "position": 1, "keyword": "O DADO", "title": "TÍTULO DO SLIDE 2", "body": "Texto fictício de exemplo.", "photoKey": null, "coverPerson": null}
  ]
}
```

## Ideias (ideas)

| Campo | Tipo | O que é |
|---|---|---|
| id | número | Identificador da ideia |
| title | texto | Título da ideia |
| kind | texto | `reel`, `carrossel` ou `imagem` |
| origin | texto | Origem: `radar`, `adaptado`, `Muse` ou `clickup` |
| status | texto | `ideia`, `gravar`, `gravado`, `editado` ou `postado` |
| isPlan | sim ou não | Se é item do plano |
| hook | texto | Gancho da ideia |
| angle | texto | Ângulo da ideia, o recorte |
| script | texto | Roteiro, quando é vídeo. Vazio quando é carrossel. |
| slidesText | texto | Texto dos slides, quando é carrossel. Vazio quando é vídeo. |
| caption | texto | Legenda pronta, com SEO |
| notes | texto | Observações da ideia |
| research | texto | Pesquisa e fontes |
| materialsUrl | texto ou vazio | Link de materiais |
| musicUrl | texto ou vazio | Link da música |
| recorder | texto | Quem grava: nome da pessoa técnica ou da pessoa comercial |
| sourceUrl | texto ou vazio | Link do original, quando a ideia vem de viral ou de notícia |
| publishBy | data ou vazio | "Publicar até", sugestão da Muse, só leitura |
| createdAt | data e hora | Data de criação da ideia |
| clickupTaskId | texto ou vazio | Id da tarefa do ClickUp, quando a ideia veio de lá ou foi para lá |
| clickupTaskUrl | texto ou vazio | Link da tarefa do ClickUp |
| clickupSyncStatus | texto | Estado do envio para o ClickUp: `none`, `pending`, `sent` ou `error` |
| clickupSyncRequestedAt | data e hora ou vazio | Quando o envio foi pedido |

## Notícias do Radar (news)

| Campo | Tipo | O que é |
|---|---|---|
| id | número | Identificador da notícia |
| title | texto | Título da notícia |
| summary | texto | Resumo da notícia |
| why | texto | Por que importa para a marca |
| angle | texto | Ângulo para virar post |
| details | texto | Detalhes confirmados da notícia |
| theme | texto | Tema da notícia |
| relevance | texto | `alta` ou `media` |
| status | texto | `novo`, `aguardando`, `virar_post`, `publicado` ou `descartado` |
| isPlan | sim ou não | Se é item do plano |
| sourceName | texto | Nome da fonte |
| sourceUrl | texto | Link real da fonte |
| publishedAt | data | Data da notícia na fonte |
| publishBy | data ou vazio | "Publicar até", sugestão da Muse, só leitura |
| extraSources | lista | Fontes extras da mesma história, com `name` e `url` |
| sameStoryWith | número ou vazio | Id do item que conta a mesma história |
| sameStoryTitle | texto ou vazio | Título da história igual |
| excludedFromAuto | sim ou não | Fora da fila automática, quando é item do plano ou mesma história |
| confirmed | sim ou não | Se o fato foi confirmado na fonte |
| imageUrl | texto ou vazio | Imagem da notícia, quando a fonte tem |
| createdAt | data e hora | Quando a notícia entrou no Radar |

## Virais (virals)

| Campo | Tipo | O que é |
|---|---|---|
| id | número | Identificador do viral |
| author | texto | Nome do autor do post original |
| authorHandle | texto | Arroba do autor, com @ |
| format | texto | `reel`, `carrossel` ou `imagem` |
| title | texto | Título do conteúdo original |
| url | texto | Link do original |
| likes | número | Curtidas verificadas lendo o Instagram direto |
| comments | número | Comentários verificados lendo o Instagram direto |
| views | número ou vazio | Views, quando o Instagram informa. Vazio para posts de terceiros. |
| publishedAt | data | Data de publicação do original |
| why | texto | Por que ele é relevante para a marca |
| thumbUrl | texto ou vazio | Miniatura, quando existe |

Perfis acompanhados (tracked profiles): lista com `id` e `handle` de cada perfil que a busca de virais acompanha.

## Publicações (publications)

| Campo | Tipo | O que é |
|---|---|---|
| id | número | Identificador da publicação |
| carouselId | número | Id do carrossel publicado |
| status | texto | `publicado` ou `agendado` |
| publishedAt | data e hora | Dia e hora da publicação |
| networks | lista | Redes em que saiu: `instagram`, `facebook`, `tiktok`, `linkedin`, `blog` |
| links | objeto | Link da publicação em cada rede, quando o agendador devolve |
| scheduler | texto | Agendador usado: `mlabs`, `woopsocial`, `outro` ou `meta` (direto pela Muse) |

## Fotos (photos)

| Campo | Tipo | O que é |
|---|---|---|
| id | número | Identificador da foto |
| photoKey | texto | Chave da foto no banco, no formato `photos/xxx` |
| name | texto | Nome do arquivo |
| url | texto | Endereço da imagem para exibir |

## Analytics

O snapshot de Analytics tem período, seguidores, publicações, impressões e views de reels, mais a série diária e as métricas por post. Os blocos de insights têm melhores e piores posts do feed e de reels da marca, melhores e piores dos concorrentes, tabela de comparação e análise fixa de 90 dias com o que fazer e o que não fazer. Tudo é gerado dentro do painel ao clicar em atualizar ou pedir nova análise.

## Newsletter

| Campo | Tipo | O que é |
|---|---|---|
| settings.enabled | sim ou não | Automação semanal ligada ou desligada |
| settings.weekday | número | Dia da semana: 1 é segunda-feira |
| settings.time | texto | Hora da edição, no formato HH:MM |
| subscribers | lista | E-mails dos assinantes, cada um com `email` e data de entrada |
| weekItems | lista | Notícias da edição da semana |
| pendingEdition | objeto ou vazio | Edição aguardando aprovação, com título e corpo |
| lastSent | objeto ou vazio | Última edição enviada, com data e hora |

## ClickUp

| Campo | Tipo | O que é |
|---|---|---|
| ideasListId | texto | Id da lista fonte de ideias |
| ideasListName | texto | Nome da lista fonte de ideias |
| ideasListUrl | texto | Link da lista fonte de ideias |
| esteiraListId | texto | Id da lista que recebe as tarefas de gravação |
| esteiraListName | texto | Nome da lista que recebe as tarefas de gravação |
| esteiraListUrl | texto | Link da lista que recebe as tarefas de gravação |
| importRequestedAt | data e hora ou vazio | Quando a leitura foi pedida |
| lastImportedAt | data e hora ou vazio | Quando a última leitura chegou |
| lastImportError | texto | Erro da última leitura, quando houve |
| pendingApprovalCount | número | Ideias importadas aguardando aprovação |
| pendingSyncCount | número | Cards da Esteira aguardando virar tarefa no ClickUp |
| sentSyncCount | número | Cards da Esteira já enviados como tarefa no ClickUp |

## Comunidade (community)

Fila de comentários com palavra-chave, comentários sem resposta, DMs e seguidores novos, com o estado de cada item (pendente ou resolvido). A fila começa vazia e é alimentada dentro do painel. A aba Comunidade existe no painel, mas a comunidade em si não existe: nada aqui menciona grupo ou link de comunidade.

A aba Comunidade também gerencia as publicações em grupos e canais do Telegram, via robô do BotFather. O Instagram e o WhatsApp não publicam em grupos por fora, só o Telegram.

| Campo | Tipo | O que é |
|---|---|---|
| telegramGroups | lista | Grupos e canais ligados ao robô, cada um com `id` e `name` |
| telegramPublications | lista | Publicações no Telegram, cada uma com `id`, `carouselId`, `groupId`, `message`, `status` (`enviado` ou `erro`) e `sentAt` |

## Relatórios semanais (weekly reports)

Relatórios semanais salvos, do mais novo para o mais velho, com período, melhor formato e tema, e contagem real de posts. Gerados a partir do snapshot de Analytics entregue pela Muse.

## Ações do painel

O painel expõe ações que rodam dentro dele, disparadas pelos botões das abas e pelos agendamentos do painel. As principais, agrupadas:

- Leitura: `listcarousels`, `listideas`, `listnews`, `listvirals`, `listphotos`, `listpublications`, `listautomations`, `listweeklyreports`, `listcommunity`, `getsettings`, `getanalytics`, `getanalyticsinsights`, `getapprovals`, `getads`, `getnewsletter`, `getclickupconfig`, `getopportunityalerts`, `getgoals`.
- Radar: `savenewsitems`, `anexarfonte`, `marcarmesmahistoria`, `desmarcarmesmahistoria`, `setnewsstatus`, `deletenewsitem`, `scanradar`, `savenewserror`, `backfillnewsimages`.
- Carrosséis: `newstocarousel`, `createcarousel`, `updatecarousel`, `upsertslide`, `moveslide`, `deleteslide`, `deletecarousel`, `discardcarousel`, `restorecarousel`, `uploadphoto`, `deletephoto`, `uploadpublishrender`, `setcarouselcoverimage`, `markpostready`, `cancelcarouselgeneration`, `finishcarouselimage`, `startpostcreation`, `generatelinkedinversion`, `savelinkedinversion`, `applycarouseladjustment`, `updatecarouseladjustment`, `setpublishby`, `savepostcreationerror`.
- Publicação: `publishpostnow`, `schedulepostpublish`, `cancelpostschedule`, `recordpublication`.
- Ideias: `createidea`, `updateidea`, `deleteidea`, `approveideaas`, `adaptviral`, `adaptreel`, `adaptposttocarousel`, `saveadaptedidea`, `saveadaptedcarousel`, `saveadapterror`, `saveadaptposterror`, `getadapterror`, `getadaptposterror`.
- Virais: `searchvirals`, `savevirals`, `saveviralserror`, `deleteviral`, `addprofile`, `removeprofile`.
- Analytics e relatório: `saveanalytics`, `saveanalyticserror`, `saveanalyticsinsights`, `refreshanalytics`, `requestinsightsupdate`, `generateweeklyreport`, `saveads`, `saveadserror`, `refreshads`, `generateadsreport`, `setgoal`.
- Automações e configurações: `createautomation`, `updateautomation`, `deleteautomation`, `updatesettings`.
- Newsletter: `addnewslettersubscriber`, `removenewslettersubscriber`, `updatenewslettersettings`, `approvenewsletter`, `recordnewslettersent`.
- ClickUp: `updateclickupconfig`, `requestclickupimport`, `importclickupideas`, `saveclickupimporterror`, `requestclickupsync`, `listclickupoutbox`, `markclickuptaskcreated`, `markclickupsyncerror`.
- Comunidade: `savecommunityitems`, `savecommunityerror`, `refreshcommunity`, `markcommunitydone`, `publishtelegram`, `updatetelegramconfig`.
- Utilidade: `importsnapshots`, `scrubemdashes`, `deliveranalyticsinsights`, `deliverideasupdate`, `applyownercleanup`, `applyownerupdates`, `applypersonrule`, `applyneocarouselmodel`, `delivercidecover`, `deliverremainingcovers`, `setcidecoverimage`, `repaircarouseldata`.
