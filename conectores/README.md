# Conectores: o que é cada um, para que serve e o que acontece se não conectar

## Como ler este guia

Um conector é uma ligação entre o painel e uma ferramenta de fora. Cada conector aqui tem três coisas, explicadas com palavras simples: o que é, para que serve e o que acontece se não conectar. Sem palavra difícil.

A regra principal, em poucas palavras:

- A Muse utiliza os conectores nativos da Meta para publicar e agendar no Instagram e Facebook, sem contratar agendador externo. Basta autorizar as contas.
- TikTok, LinkedIn, YouTube e outras redes fora da Meta precisam de um agendador, que é uma ferramenta externa que publica por você.
- O agendador pode ser trocado: mLabs, WoopSocial ou outro. O mLabs é opcional, não é obrigatório.

## 1. Ecossistema Meta: o que a Muse já faz sozinha

A conexão nativa elimina a necessidade de contratar um agendador para Instagram e Facebook. Threads também integra o ecossistema da Muse; a inclusão de seu fluxo de publicação no painel deve respeitar o suporte de formatos. Conectar WhatsApp ou Messenger não implica autorização para publicar em grupos.

- **O que é:** a ligação da Muse com o Instagram e o Facebook. É a ligação com a Meta, a empresa dona das duas redes.
- **Para que serve:** publicar e agendar posts, carrosséis, reels e stories no Instagram e no Facebook, direto pelo painel, sem ferramenta externa.
- **O que acontece se não conectar:** o painel não publica em nenhuma rede. É o primeiro conector a ligar.
- **Como conectar:** pela conexão da Meta na Muse, com a conta do Instagram e a Página do Facebook da marca.

## 2. Agendador: mLabs, WoopSocial ou outro

- **O que é:** o agendador é a ferramenta externa que publica nas redes fora da Meta. Ele recebe o post aprovado do painel e publica no TikTok, no LinkedIn, no YouTube e nas outras redes fora da Meta.
- **Para que serve:** publicar e agendar nas redes que a Muse não alcança sozinha.
- **O que acontece se não conectar:** Instagram e Facebook continuam publicando normalmente. TikTok, LinkedIn, YouTube e as outras redes fora da Meta ficam como pendentes no painel, sem fingir que publicaram.
- **Opções:**
  - **mLabs:** Conecta por MCP, em `https://mcp.mlabs.io/mcp`. É pago e é opcional, não é obrigatório.
  - **WoopSocial (woopsocial.com):** ferramenta gratuita para agendar e publicar posts. O plano free tem 2 contas e posts ilimitados, e cobre 9 redes, incluindo Instagram, Facebook, TikTok e LinkedIn. Conecta por MCP em `https://api.woopsocial.com/mcp`.
  - **Outro:** qualquer agendador que receba o post aprovado com imagens e legenda e devolva o estado e o link da publicação.
- **Como conectar:** o mLabs conecta pelo fluxo da Muse para o servidor MCP. O WoopSocial conecta pelo servidor MCP dele. Outro agendador conecta do jeito que ele oferecer, e a forma precisa ser verificada na instalação.

## 3. Meta Ads e Business Manager: os anúncios pagos

- **O que é:** a ligação com o Gerenciador de Negócios da Meta, onde ficam as contas de anúncio. É o lugar onde a marca cria os anúncios pagos do Instagram e do Facebook.
- **Para que serve:** mostrar os números dos anúncios na aba Tráfego Pago: quanto foi gasto, quantas pessoas viram e quantos cliques teve.
- **O que acontece se não conectar:** a aba Tráfego Pago fica sem dados. O resto do painel funciona normalmente.
- **Como conectar:** pela conexão do Business Manager na Muse, com a conta de anúncios da marca.

## 4. ClickUp ou Trello: as tarefas e os roteiros

- **O que é:** o ClickUp é uma ferramenta para organizar tarefas em listas. O Trello faz o mesmo, de um jeito parecido. É onde as ideias e os roteiros podem viver como tarefas.
- **Para que serve:** trazer ideias, roteiros e vídeos que estão como tarefas no ClickUp ou no Trello para a aba Ideias, para aprovar. E mandar as ideias que vão para a Esteira de gravação de volta como tarefas, marcando quem vai gravar.
- **O que acontece se não conectar:** o painel funciona sem ele. As ideias só entram pelo formulário da aba Ideias, e as tarefas de gravação não são criadas fora do painel.
- **Como conectar:** o ClickUp conecta com um código pessoal, gerado no ClickUp em avatar, Settings, Apps, API Token, Generate. O código entra só pelo cartão seguro da Muse, nunca no chat. O Trello conecta do jeito que ele oferecer, e a forma precisa ser verificada na instalação.
- **Exemplo de conector construído:** ver `CONECTOR-CLICKUP-EXEMPLO.md` nesta pasta.

## 5. WordPress: o blog

- **O que é:** o WordPress é o sistema do blog da marca. É onde os textos longos do blog ficam publicados.
- **Para que serve:** publicar as notícias do Radar como posts do blog, com capa e texto em estilo de blog, e depois mandar as redes para lerem o blog.
- **O que acontece se não conectar:** o blog fica pendente. As notícias só vão para as redes, sem passar pelo blog.
- **Como conectar:** com o login de administrador do WordPress, ou via Git, conforme a hospedagem do site. O envio fica registrado como pendente até a conexão e um post de teste passarem. Nunca prometer publicação automática até o teste passar.
- **Os dois tipos de WordPress:** não é a mesma coisa. O WordPress.com é o site hospedado neles: já vem com servidor MCP embutido e conecta com login, sem plugin. O WordPress na sua hospedagem é o site que você mesmo hospeda: conecta pelo plugin oficial gratuito MCP Adapter com senha de aplicativo, ou pela API do WordPress com senha de aplicativo. Na aba Conectores, as duas rotas aparecem rotuladas no mesmo card, cada uma com seu botão Conectar.

## 6. E-mail da newsletter: Gmail, Hotmail, Outlook ou outro

- **O que é:** o e-mail que envia a newsletter. É o remetente, o e-mail que aparece como quem enviou.
- **Para que serve:** enviar o resumo da semana por e-mail para a lista de assinantes.
- **O que acontece se não conectar:** a newsletter é preparada no painel, mas não pode ser enviada. A lista fica guardada, esperando o e-mail.
- **Como conectar:** pela conexão de e-mail na Muse: Gmail, Hotmail, Outlook ou outro. A lista de e-mails começa vazia.
- **Limite:** o limite de envio é o do provedor de e-mail. Uma conta comum de Gmail envia cerca de 500 e-mails por dia. Para listas grandes, usar uma ferramenta própria de newsletter.

## 7. Git: guardar o painel e conectar o WordPress

- **O que é:** o Git é uma ferramenta para guardar versões de arquivos. O GitHub é um lugar na internet para guardar esses arquivos e compartilhar.
- **Para que serve:** guardar o pacote deste painel com todas as versões, e conectar o WordPress quando a hospedagem do site usa Git.
- **O que acontece se não usar:** o painel continua funcionando. Só não fica guardado no GitHub e o WordPress precisa ser conectado pelo login.
- **Como usar:** ver o `LEIA-ME.md` do pacote, no passo de publicar no GitHub.

## 8. Telegram: publicar em grupos e canais

- **O que é:** o Telegram é um aplicativo de mensagens, parecido com o WhatsApp, onde dá para criar grupos e canais. Um robô do Telegram é um programa que publica por você, criado pelo BotFather, que é o robô oficial do Telegram para criar robôs.
- **Para que serve:** publicar o conteúdo aprovado em grupos e canais do Telegram, pela aba Comunidade do painel.
- **O que acontece se não conectar:** a aba Comunidade mostra só a fila de comentários, DMs e seguidores novos. A publicação em grupos e canais fica pendente, sem fingir que publicou.
- **Como conectar:** criar o robô no Telegram pelo BotFather e informar o token na importação. O token entra só pelo cartão seguro da Muse, nunca no chat e nunca em arquivo. Depois, colocar o robô dentro dos grupos e canais onde ele vai publicar.
- **Importante:** o Instagram e o WhatsApp não publicam em grupos por fora. Só o Telegram publica em grupos e canais por fora. E o Telegram não aparece em CTA, palavra-chave ou DM de boas-vindas.

## 9. MCP e APIs: conectar outras ferramentas e outras IAs

- **O que é:** MCP e API são as portas que uma ferramenta de fora abre para a Muse conversar com ela. Na aba Conectores existe uma seção chamada MCP e APIs, onde essas conexões ficam listadas com o estado de cada uma.
- **Para que serve:** ligar o painel em outras ferramentas e em outras IAs, para fazer outros serviços além dos que já vêm prontos. Entram nela, por exemplo, a API do agendador usado para TikTok e X e o robô do Telegram.
- **Botão certo para cada estado:** conectado mostra "Desconectar", nunca "Reconectar". Desconectado mostra "Conectar". Todo botão funciona clicando dentro do painel, abrindo a página segura da Muse direto do botão, com o resultado ou o erro na própria aba. Nada volta para a conversa. Senha e chave são digitadas só na página segura, nunca na tela do painel.
- **Outras IAs:** dá para conectar outras IAs e usar os tokens da própria pessoa. O OpenRouter é uma chave só que alcança muitos modelos de IA. Também dá para conectar a chave direta de cada IA: OpenAI, Anthropic e Google Gemini. Essas são pagas por uso no provedor, diferente das conexões gratuitas, e o card diz isso claramente.
- **Novo conector:** existe um espaço para adicionar outra conexão, escolhendo o tipo, servidor MCP, chave de API ou OAuth, com nome e endereço do serviço. O conector registrado vira um card na seção, com estado e botão.
- **Limite honesto:** nem todo serviço tem página segura que o painel abra sozinho. Nesses casos, o Conectar registra o pedido no painel e o card fica "aguardando configuração", sem fingir que conectou. A configuração é feita uma vez e depois a conexão vive no painel igual às outras. O GitHub não aparece na aba Conectores.
