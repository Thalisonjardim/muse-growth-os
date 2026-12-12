# PROMPT.md: Muse Growth OS — especificação portátil

> Status: especificação de comportamento planejado. Nem todas as integrações estão validadas; teste permissões e conexões antes de considerar qualquer módulo funcional. Exemplos de nicho, identidade e pessoas não são requisitos.

## O que é este pacote

Este documento especifica o Muse Growth OS, projeto independente criado por Thalison Jardim para gestão de conteúdo e automação de redes sociais em qualquer nicho. A Muse deve recriar o painel na conta de cada usuário, usando exclusivamente a identidade confirmada na instalação.

O painel é construído como artefato web fullstack, com dados salvos. Ele NÃO é uma página estática. Ele NÃO publica nada sozinho. Nada é criado, publicado, agendado ou enviado sem aprovação do dono, mostrando conta, imagens em ordem e texto exato.

Leia também `VARIAVEIS.md` antes de construir. A instalação usa a importação inteligente, ver seção 27: a Muse primeiro lê o que já existe na conta nova, o Instagram conectado, os posts, a identidade visual, o estilo de carrossel e as ferramentas já ligadas, mostra tudo que encontrou para a pessoa confirmar ou ajustar, e só pergunta o que não encontrou. `VARIAVEIS.md` é a lista de confirmação, não um questionário em branco. Todas as variáveis da marca de exemplo marcadas como `[EXEMPLO]` precisam ser trocadas pelos valores da nova conta. Nada de dado real da marca de exemplo vai para a nova instalação: sem e-mails, sem tokens, sem senhas, sem chaves, sem valores reais de seguidores ou de contas. A detecção acontece na hora da instalação, na conta nova, não agora.

## 1. Regra governante

- O agendador externo serve SÓ para agendamento e publicação de posts aprovados. Analytics, Radar, virais e relatório rodam dentro do painel, nunca pelo agendador.
- Tudo roda dentro do painel: buscas, atualizações e mudanças disparam ao clicar e o resultado ou o motivo do erro aparece na própria aba. Nada volta para a conversa e nada fica salvo como pedido para fazer depois no chat. Vale para Analytics, Radar, Ideias, Busca de Virais, Tráfego Pago, Comunidades, adaptações, ClickUp nos dois sentidos, Newsletter, Conectores, Automações e Regras. Enquanto trabalha, o botão mostra o andamento e a lista se atualiza sozinha.
- Nada é criado automaticamente para encher o painel. Um carrossel só é criado quando o dono clica em "criar post" ou pede explicitamente. A Muse gera o carrossel completo, imagens e textos, sem esperar upload de arquivo. Só quando o dono disser que vai subir algo é que se acrescenta um card com o arquivo que vier.
- Não existe limite de publicação. A marca publica todo dia, imagem, carrossel e vídeo, várias vezes por dia. Qualquer informação de limite (posts por semana, máximo de reels por dia, máximo de carrosséis densos por semana) é proposta descartada e não entra no painel nem nas regras.
- Não existe Calendário Editorial. O Telegram existe SÓ na aba Comunidade, para gerenciar publicações em grupos e canais do Telegram, via robô do BotFather. Sem cross-post, sem CTA, sem automação de palavra-chave e sem DM de boas-vindas com link de Telegram. Não existe comunidade: nunca mencionar uma.
- CTA, palavra-chave e link de comunidade foram removidos. Os campos não aparecem nas telas e os valores nas configurações ficam vazios. A automação de resposta por palavra-chave fica desligada e com a configuração zerada.

## 2. O que a Muse faz sozinha e o que precisa de ferramenta externa

- Priorizar os recursos nativos de pesquisa, criação de imagens, construção de painéis, análise e tarefas recorrentes da Muse. As ferramentas externas ampliam o sistema, não são dependências da operação básica. Instagram e Facebook utilizam a publicação nativa. Threads pode ser integrado através do recurso nativo correspondente, sem exigir agendador externo; adicionar o destino após verificar o formato e o fluxo. Não confundir integração com WhatsApp ou Messenger com envio automático para grupos.

Esta é a regra de conectores do painel, e a aba Conectores mostra esta mesma explicação.

- A Muse, sem conectar nada de fora, já publica no Instagram, no Facebook e em tudo que é da Meta, porque os conectores da Meta já fazem parte da Muse. Publicar e agendar nessas redes não precisa de ferramenta externa.
- As redes fora da Meta precisam de uma ferramenta externa, um agendador. São elas: TikTok, LinkedIn, YouTube e qualquer outra rede fora da Meta. Para essas, o painel entrega o post aprovado ao agendador configurado.
- O agendador é trocável e fica EM ABERTO. Opções: mLabs, WoopSocial ou outro. O mLabs é OPCIONAL, não obrigatório. O painel pode ser configurado sem mLabs. Sem agendador conectado, as redes fora da Meta ficam como pendentes, sem fingir que publicaram.
- A aba Conectores mostra, para cada conector, se já está integrado, se está disponível para conectar ou se ainda não está integrado, com esta explicação de o que é possível sem nada externo e o que precisa de ferramenta externa.
- Outras ferramentas ficam em aberto e são opcionais: Trello como alternativa ao ClickUp para tarefas e roteiros, Hotmail e Outlook como alternativa de e-mail remetente para a newsletter, e Git como opção de conexão para o WordPress e para versionar o painel.

## 3. Agendador trocável (mLabs opcional)

- A configuração do painel tem o campo do agendador: qual agendador está configurado (mLabs, WoopSocial ou outro), e o estado da conexão dele.
- O mLabs se conecta por MCP, em `https://mcp.mlabs.io/mcp`, com OAuth. Não é obrigatório.
- O WoopSocial (woopsocial.com) é uma ferramenta gratuita para agendar e publicar posts. O plano free tem 2 contas e posts ilimitados, e cobre 9 redes, incluindo Instagram, Facebook, TikTok e LinkedIn. Ele tem API e servidor MCP próprios em `https://api.woopsocial.com/mcp`, que é por onde a Muse fala com ele. Como a Muse já publica no Instagram e no Facebook sem ferramenta externa, o WoopSocial entra como uma opção gratuita para agendar e publicar, inclusive nas redes fora da Meta que ele cobre. Na instalação, conferir a lista completa das 9 redes e deixar como pendente a rede que nenhum agendador escolhido cobre.
- Outro agendador qualquer pode ser ligado no lugar, desde que receba o post aprovado com imagens e legenda e devolva estado e link. O nome do agendador aparece na tela de publicação, para o dono saber por onde o post vai sair.
- Enquanto nenhum agendador estiver conectado, o fluxo de publicar mostra o aviso de que as redes fora da Meta estão pendentes de conexão, e só permite publicar nas redes da Meta.

## 4. Abas do painel

O painel tem 13 abas, nesta ordem: Analytics, Aprovações, Ideias, Busca de Virais, Posts, Esteira, Radar, Comunidade, Automações, Regras, Tráfego Pago, Newsletter e Conectores.

Cada aba tem, lá em cima, uma descrição rápida do que a aba faz e do que dá para fazer nela. Textos longos nas abas são cortados: só notas curtas, como a observação de que nada é publicado automaticamente.

## 5. Aba Conectores

- A aba Conectores lista tudo que o painel precisa para funcionar, com o estado de cada um.
- Para cada conector, a aba mostra: o que ele faz, se já está integrado, se está disponível para conectar ou se ainda não está integrado, e o botão ou o caminho para conectar.
- A aba explica tudo com palavras simples, para qualquer pessoa entender, mesmo sem conhecimento técnico. Cada conector tem uma explicação curta e bonita com três coisas: o que é, para que serve e o que acontece se não conectar. Sem palavra difícil.
- A aba traz a mesma explicação da seção 2: o que a Muse faz sozinha, sem conectar nada de fora (Instagram, Facebook e tudo da Meta), e quais redes precisam de ferramenta externa (TikTok, LinkedIn, YouTube e outras fora da Meta), com o agendador trocável (mLabs, WoopSocial ou outro).
- Conectores listados: Instagram e Facebook (Meta, nativos da Muse), agendador (mLabs, WoopSocial ou outro), Meta Ads e Business Manager (Tráfego Pago), ClickUp (tarefas e roteiros, opcional, com Trello como alternativa em aberto), WordPress (blog, via login de administrador ou via Git), e-mail remetente da newsletter (Gmail, Hotmail, Outlook ou outro), e Telegram (opcional e gratuito, para publicar em grupos e canais, via robô do BotFather).
- Nada de credencial aparece na aba. Login, token e senha entram só pelo fluxo seguro da Muse, nunca digitados na tela do painel e nunca salvos em texto no painel.
- Botão conforme o estado: conector conectado mostra "Desconectar", nunca "Reconectar"; desconectado ou disponível mostra "Conectar". Todo botão funciona clicando dentro do painel, abrindo o fluxo seguro da Muse direto do botão, com o resultado ou o motivo do erro na própria aba. Nada volta para a conversa e nenhum card manda a pessoa para o chat. Botão que não faz nada é defeito: a verificação de cada botão é clicando nele.
- GitHub não aparece na aba Conectores. Ele pode continuar conectado na Muse para blog e site, mas não é card da aba.
- Seção "MCP e APIs" dentro de Conectores: as conexões de API e de servidor MCP ficam listadas nela, com estado real e os mesmos botões Conectar e Desconectar funcionando dentro do painel. Entram nela, por exemplo, a API do agendador usado para TikTok e X e o robô do Telegram.
- WordPress aparece com as duas rotas rotuladas no mesmo card, porque não é a mesma coisa: WordPress.com, o site hospedado neles, já tem servidor MCP embutido e conecta com login OAuth, sem plugin; WordPress na hospedagem própria conecta pelo plugin oficial gratuito MCP Adapter com senha de aplicativo (Application Password), ou pela API REST com senha de aplicativo. A diferença é explicada em palavras simples no card, e cada rota tem seu botão Conectar.
- Subseção "Outras IAs" em MCP e APIs: conectar outras IAs para outros serviços, usando os tokens da própria pessoa. Opções: OpenRouter, uma chave só que alcança muitos modelos de IA, e as chaves diretas de cada IA, OpenAI, Anthropic e Google Gemini. Cada card diz claramente que é pago por uso no provedor, diferente das conexões gratuitas. Nada é conectado sem a pessoa clicar e aprovar.
- Espaço "Novo conector" em MCP e APIs: a pessoa adiciona outra conexão escolhendo o tipo, servidor MCP, chave de API ou OAuth, com nome e endereço do serviço. Nome, tipo e endereço ficam salvos no painel; credencial nunca é digitada no painel e entra só na página segura da Muse, aberta pelo botão. O conector registrado vira card na seção, com estado, Conectar e remover registro com confirmação. Validação com erro visível, sem perder o que foi digitado.
- Limite honesto da plataforma, dito no card: nem todo serviço tem fluxo seguro que o painel abra sozinho. Para WordPress, outras IAs e serviço novo qualquer, o Conectar registra o pedido no painel e o card fica "aguardando configuração" do lado da Muse, sem fingir que conectou. A configuração é feita uma vez e depois a conexão vive no painel com estado e botão igual às outras. O mesmo vale para desconectar credencial guardada no cofre sem página de desconexão: o card avisa isso na aba, sem fingir que desligou.
- Conectar funciona de dentro do painel, inclusive outras IAs, WordPress e novo conector: o clique em Conectar inicia a conexão real a partir do painel e apresenta a página segura de configuração da Muse no próprio card, para a pessoa colar a chave só na página segura, nunca na tela do painel. Depois de concluir, o painel verifica a conexão com uma chamada real e inofensiva e mostra o card como conectado, com Desconectar. Pedido registrado que não vai para lugar nenhum é defeito: nada de "aguardando configuração" como beco sem saída nem de mandar a pessoa para a conversa.

## 6. Fluxo principal do painel

- Analytics é a parte principal.
- Radar mostra as notícias cedo, já apontando a mais relevante.
- Ideias carregam curadoria pronta e viram post com um clique, sem passar pelo Radar.
- Clicar na notícia mais relevante cria o carrossel com um clique, com a imagem pronta no modelo do Canva. Não existe estado de "aguardando finalização": enquanto a imagem não está pronta, o card mostra "gerando imagem" no topo.
- Aprovação é um botão. Depois de aprovado, Publicar ou Agendar, com checkboxes de redes.
- Aprovações é só para aprovar o que já está pronto. A fila mostra apenas post finalizado, com todos os slides e a legenda completa, aguardando aprovação. Sem itens da Esteira, sem Ideias, sem notícias do Radar, sem rascunhos e sem placeholders de geração na aba Aprovações: cada um vive na sua aba. O contador da aba reflete só essa fila, que pode estar legitimamente vazia. Publicado ou agendado sai da fila e fica registrado com dia, hora, redes e link quando disponível.
- Escolher Reels gera só o roteiro. O item vai para a Esteira: Gravar, Gravado, Editado, Postado.
- Todos os cards são clicáveis e abrem o detalhe completo: Radar, posts, ideias, virais. Em todas as partes existem ações de aceitar, remover, descartar, apagar e cancelar geração.
- Posts aparecem um acima do outro, em lista vertical, nunca em grade.
- A página de Posts tem o post pronto com o preview de celular ao lado, o texto do outro lado e os botões um em cima do outro, sem esticar. Os slides são desenhados nas proporções exatas do Canva, 1080 por 1350, escalados por inteiro, para o preview não cortar texto.
- Baixar carrossel baixa o carrossel inteiro em um único ZIP, com todos os slides em 1080 por 1350, numerados em ordem, prontos para WhatsApp.

## 7. Fluxo de publicar em 3 passos

- Passo 1: selecionar as redes. Instagram, Facebook, TikTok, LinkedIn e Blog WordPress, quando o blog estiver conectado. Redes fora da Meta sem agendador conectado aparecem como pendentes.
- Passo 2: marcar pessoas. Os fundadores da marca já vêm pré-marcados, e dá para adicionar por @ e remover. A marcação vale só para Instagram e Facebook.
- Passo 3: escolher Publicar agora ou Agendar, com confirmação. Nada publica antes do passo 3. O botão Publicar só aparece no passo 3.
- Cancelar em qualquer passo encerra o fluxo e volta ao passo 1, com redes, marcações, agendamento e erros resetados. Nenhum caminho de cancelamento deixa o botão Publicar exposto.
- A publicação vai só para as redes marcadas, pelo agendador configurado para as redes fora da Meta, e direto pela Muse para Instagram e Facebook. Todos os slides do carrossel são renderizados como PNG em 1080 por 1350 e enviados em ordem.
- Rotas fixas por rede: Instagram, Facebook e Threads publicam direto pelos conectores da Muse, nunca pelo agendador. As redes fora da Meta vão pelo agendador configurado, e pode haver mais de um agendador, um para cada grupo de redes, por exemplo um para LinkedIn e YouTube e outro para TikTok e X. O agendador serve só para as redes que precisam dele.
- X recebe a capa como imagem, título e descrição rápida que caiba no limite do X, e o link do post no site ou blog. Se o link ainda não existir, o X fica pendente para tentar de novo: nunca publica sem link e nunca inventa endereço.
- LinkedIn recebe sempre o carrossel como uma única imagem de capa, com todo o conteúdo reescrito em prosa organizada. Nunca carrossel e nunca texto copiado dos slides. A versão em prosa fica salva no carrossel e pode ser editada.
- TikTok, imagem ou carrossel, sempre oferece música automática no agendador.
- TikTok recebe versão vertical própria: para carrossel ou imagem única, gerar a versão 1080 por 1920 (9:16) de cada slide, fundo preto com o slide centralizado, e publicar como carrossel de fotos. Nunca subir no TikTok os slides originais 1080 por 1350. Quando houver vídeo, vai o vídeo. Vale igual no fluxo principal e ao publicar depois nas redes que faltaram: rede faltante recebe o mesmo formato da rede, nunca a imagem de outra rede.
- Depois de publicado ou agendado, o post sai da fila de Aprovações e fica registrado com dia e hora da publicação, redes e link da publicação, quando o agendador devolver o link.

## 8. Modelo de carrossel

Especificação completa em `MODELO-CARROSSEL.md`. Resumo das regras que não mudam:

- Carrossel de até 7 cards em 1080 por 1350. Começa com 5 e vai até 7. O que manda é a informação: se ela estiver bem passada, fácil de entender o que é, por que e para que, funciona. Não é só botar card.
- Paleta: azul-marinho bem escuro nos slides internos, verde-lima vivo nos destaques e no último card, azul claro nas palavras de destaque dos slides escuros, texto branco.
- Capa: foto criada, pessoa grande e centralizada, cabeça mais para cima, corpo sumindo no escuro embaixo, terço inferior livre para título e subtítulo. Título e subtítulo maiores e mais encorpados, um pouquinho abaixo do meio, sempre completos e nunca cortados. Título com gatilho mental e informação.
- O título nunca pode ter baixo contraste com o fundo. Se o azul não der para enxergar bem, trocar para branco ou fortalecer o degradê escuro atrás do texto.
- Quando a imagem de fundo tiver alguma coisa interessante na mão do personagem, ela precisa aparecer: colocar o personagem mais alto, para a mão e o objeto ficarem visíveis e não serem cobertos pelo título ou pelo subtítulo.
- Fundo diferente e criativo por post, com gradiente, luz e neon. Nunca imagem crua da internet. Variar a cor da camisa, a pose e o objeto em cada capa. O rosto nunca muda.
- Slides do meio: título mais acima, na parte de cima do card, maior e com destaque. Sem linha de progresso, sem número do card, sem indicador de passo, sem ícone e sem selo do tema. Manter o subtítulo e o quadro com o número embaixo. Centralizar o bloco de cada card no espaço livre, com respiro parecido em cima e embaixo, ajustando card por card.
- Último card: estilo original. "Salve" e "Siga o perfil" bem pequenininhos lá em cima, sem faixa embaixo, título um pouquinho menor e com peso de fonte maior, título e subtítulo mais centralizados, arte minimalista com bastante espaço de respiro. Palavras de destaque em branco, nunca azul. Sem imagem, só o fundo verde-lima com os textos. "Salve" e "Siga o perfil" aparecem só no último card.
- O post de imagem única usa a mesma estrutura de capa: pessoa grande e centralizada, cabeça mais para cima, corpo sumindo no escuro, título embaixo.
- O texto do carrossel é uma conversa: textos de apoio com 2 a 4 linhas curtas, falando com o leitor, com pergunta, exemplo e ligação entre os slides. Vale para os slides e para a legenda.
- Todo número no carrossel tem que ser a informação em si, com explicação específica do que ele é e por que importa. Número só para encher o card ou para decorar sai.
- Nunca colocar barra nos títulos. Nunca colocar travessão em nenhuma parte do painel, dos roteiros, dos slides e das legendas. Usar ponto, vírgula ou dois-pontos no lugar. Os títulos quebram de linha pela largura, de forma natural.
- O arroba é sempre o handle da conta, nunca outro. Use somente o arroba confirmado. Vale para rodapé dos cards, preview, PNG final e legendas. O handle é variável de instalação, ver `VARIAVEIS.md`.
- A régua de relevância vale antes de criar ou indicar um carrossel: a informação é relevante, vai ajudar alguém e vai fazer o seller seguir a marca? Se não estiver nesse nível, melhorar o texto ou nem indicar. O objetivo é furar a bolha.
- Legenda maior que o costume, pensando em SEO, com 3 a 5 palavras-chave encaixadas na conversa, de forma natural, sem forçar. Hashtags: testar 3 a 5 por post, com as palavras-chave mais específicas do tema. Sem fonte na legenda: a fonte fica só no Radar e nos dados do painel, nunca na legenda.
- Persona por tema: a pessoa técnica cobre Mercado Livre, nota fiscal, financeiro e margem, com tom mais sério e técnico. A pessoa comercial cobre IA, TikTok e novidades de vendas, com tom mais solto e engraçado. Tema genérico da marca: os dois fundadores. Tema de outra marca ou plataforma: a pessoa daquele tema, criada no mesmo estilo. A capa e o roteiro já nascem com a pessoa certa pelo tema, e a área de ajustes permite trocar.
- Consistência do rosto: as pessoas têm que ser iguais em todos os posts, visualmente, com a mesma estética. Sempre gerar a partir das mesmas referências, que são variáveis de instalação: foto de referência de cada pessoa. Nunca mudar idade, barba, cabelo ou traços entre posts. A aparência deve ser definida pelas referências autorizadas de cada pessoa; nunca reutilizar traços de outra conta.

## 9. Roteiros de Reels

- Roteiro de 60 a 90 segundos, pronto para gravar e para editar, seguindo a skill em `skills/roteiros-humanizados/`.
- Estrutura: gancho nos 3 primeiros segundos, contexto, o que muda na prática, o que fazer agora, fechamento com pergunta. Cada bloco tem fala completa, ênfase, texto na tela e edição, com o tempo de cada bloco visível.
- Leitura organizada: gancho em destaque no topo, FALA em texto grande e legível, NA TELA visualmente distinto em chip ou quadro separado, sem se misturar com a fala, EDIÇÃO menor e discreta.
- O roteiro completo só aparece ao clicar para abrir o card. Não há preview de vídeo em lugar nenhum, porque não há vídeo.
- O roteiro mostra para quem ele é ideal e usa o tom daquela pessoa.

## 10. Publicar até

- Cada ideia e cada post pronto mostra um "Publicar até", uma data limite de publicação. Depois dessa data o conteúdo fica velho, atrasado, já não encaixa mais, perdeu a data.
- O "Publicar até" é decisão e sugestão da Muse, colocada no card pela Muse, decidindo pela data em que o conteúdo vai ficar velho, perder o hype ou passar o dia do evento. Não é cálculo automático do painel.
- Ele aparece do lado, como selo com a nota "Sugestão da Muse". Não é editável: sem campo para editar, sem botão para alterar o prazo, em ideias, posts e notícias do Radar. Só leitura.
- Quando a data limite passar, a ideia ou o post fica marcado como vencido, mas isso não bloqueia nada: o painel só avisa que passou da sugestão da Muse e libera aprovar, publicar e virar post, para o dono publicar se quiser.

## 11. Ideias

- A aba Ideias tem ideias de três fontes, com a fonte bem visível no card: do Radar, com curadoria pronta; de virais dos concorrentes, com o link do original; e ideias da Muse, de análise própria, mesmo sem vir de notícia ou de viral. Mais uma fonte: do ClickUp, com origem "Do ClickUp", ver seção 15.
- Cada ideia vira post direto dali, sem passar pelo Radar, com curadoria pronta, sem duplicadas, ordenadas por relevância e urgência, sem selo de plano.
- Uma ideia que já foi publicada não volta para a lista. Antes de mostrar uma ideia, verificar no Instagram da marca e na fila de publicações do painel se aquele tema já foi publicado. Se já foi, não colocar a ideia de novo.
- Ordenação padrão: os mais novos primeiro. Opção de trocar a ordenação por data, relevância, prazo de publicação ou tema.
- Os temas em destaque na aba Ideias são clicáveis: o clique abre o detalhe da notícia dentro da aba, sem trocar de aba, e há botões para abrir no Radar, em Posts ou na Esteira.
- Botão "Pesquisar link ou texto" ao lado de "Buscar agora" e "Nova ideia": a pessoa cola um link, um texto que chegou para ela, ou os dois, escolhe o formato, reel, carrossel ou imagem única, e toca em "Pesquisar e adaptar". A pesquisa roda dentro do painel, lê o material, confere as informações nas fontes e a ideia completa entra marcada como "Do seu link ou texto", com o link original guardado no card. Enquanto pesquisa, o andamento aparece na aba e a lista se atualiza sozinha. Se der problema, o motivo aparece ali e o material fica no campo para tentar de novo.
- A ideia que vem dessa pesquisa aparece como a última, a mais recente, no topo do Banco de ideias, com o selo verde "Última pesquisa · a mais recente". Ao terminar, surge um alerta de notícia pronta igual ao do Radar: notificação no alto da aba Ideias, com bolinha vermelha piscando também no nome Ideias em qualquer aba. Um toque nela abre o detalhe completo da ideia e a notificação para. O alerta tem as opções de remover o alerta e de parar a notificação, para a pessoa dispensar sem precisar abrir.
- Carrossel criado a partir de ideia ou notícia nunca nasce quebrado: título da capa em caixa alta com palavra-chave em cor, todo card interno com título, texto interno de ângulo nunca vaza para dentro do slide, último card sem pílula de seção e legenda sem fonte. Antes de entregar, os slides salvos são lidos um por um e conferidos contra o modelo.
- Rosto de cada pessoa que aparece nas capas tem uma skill própria, com a foto enviada pelo dono como referência principal. Capa gerada sem essa foto tende a sair outra pessoa. Quando o rosto estiver em dúvida, o preview da imagem nova vai para o dono aprovar antes de trocar no painel.
- Formulário de ideia nova completo, tudo por texto e link, sem upload: título, formato com caixinha (vídeo, carrossel ou imagem), roteiro se vídeo, texto dos slides se carrossel, informações, link de materiais, link de referência, pesquisa e fontes, data de publicação prevista. A ideia criada entra na lista com todos esses dados visíveis no detalhe.

## 12. Busca de Virais

- A busca de virais traz conteúdo dos últimos 30 dias com mais de 500 curtidas, incluindo reels, carrosséis e imagens, cada um com o formato bem marcado no card. Nunca inventar views.
- Ordem da busca: perfis seguidos, perfis que o dono segue, perfis semelhantes.
- Cada viral tem o link do original. Virais adaptados viram ideias mantendo o link do original.
- A busca roda dentro do painel: clicou em "Buscar agora", a leitura dos perfis acompanhados começa na hora e os virais entram direto na aba, com formato marcado e link do original, sem repetir o que já está lá. Números verificados lendo o Instagram direto.
- Perfis acompanhados são variáveis de instalação: até 5 concorrentes salvos no agendador, mais a lista de semelhantes que a Muse acompanha na análise, sem cadastrar no agendador.

## 13. Radar

- O Radar mostra notícias cedo, já apontando a mais relevante.
- Deduplicação por história, não por URL ou título. Ler cada notícia inteira e identificar histórias idênticas. De cada história, entregar só a melhor versão, a mais completa, mais recente e de fonte mais confiável, e anexar as demais como fonte extra, nunca como item novo.
- Ler e entender a notícia antes de decidir: comparar o fato, quem foi atingido, o que aconteceu, quando o fato aconteceu e os números principais, contra todos os itens já registrados, de qualquer dia e qualquer site. Título reescrito ou traduzido, outro portal republicando, agregador, cobertura um ou mais dias depois contando o mesmo evento, resumo, análise ou repercussão sem fato confirmado novo: é a mesma história, não cria item novo, não avisa como novidade e não publica de novo. Desenvolvimento só com fato confirmado realmente novo, anexado ao item existente. A barreira vale nas três portas: na varredura que encontra a notícia, no salvamento no painel e no despacho automático, que nunca republica duplicata.
- Frescura: priorizar notícias das últimas 24 horas, aceitar até 48 horas se muito relevante, nada com mais de 7 dias, salvo item do plano com prazo duro.
- Ordenar por momento e dia, os mais novos em cima, com opção de ordenar por relevância e tema. Itens do plano aparecem primeiro, com selo DO PLANO, e nunca entram em automação.
- Notícia forte e muito relevante ganha selo e bolinha piscando no card. A bolinha só para de piscar quando a pessoa abrir a notícia e descartar, avançar para virar post ou marcar como Aguardar. Aguardar guarda o item sob o filtro Aguardando, com opção de voltar para aprovar.
- O alerta de oportunidade pisca na aba lateral com a contagem e para de piscar quando o alerta é visto no Radar. O clique abre o detalhe da notícia dentro do painel, com resumo, fato confirmado, por que importa, ângulo, fontes e ações, sem ir ao site. O alerta só some ao descartar, virar post ou parar de notificar aquele tema específico.
- O alerta de notícia mostra a data e o horário da notícia. Quando o horário disponível é o de quando o radar encontrou, o card diz isso claramente, por exemplo "encontrada pelo radar em 12/12 às 15:52", no fuso da pessoa, sem apresentar horário de encontro como horário da matéria.
- A busca do Radar roda dentro do painel, a cada 4 horas, 6 vezes por dia, por agendamento do próprio painel ou quando o dono clicar para atualizar. Deduplica por história e os itens novos entram direto na aba, com título, resumo, por que importa, fonte, link e data reais.

## 14. Analytics

- A aba principal. Mostra o snapshot entregue pela Muse, com período, seguidores, publicações, impressões e views de reels.
- Janela de tempo com seletor, permitindo períodos maiores que 90 dias, até 180 e 365 dias. Acima de 90 dias, os dados da marca vêm do agendador, mas os dos concorrentes não dá para pegar: mostrar um aviso no topo dizendo isso. Abaixo de 90 dias, tudo vem direto do Instagram.
- Gráficos com legenda das cores, com o nome de cada série ao lado da sua cor. Visual simples, com hierarquia clara e menos densidade, sem tirar nenhum dado.
- Ao passar o mouse nos gráficos, um painel fixo e estável abaixo dos gráficos mostra o preview do post daquele resultado, com imagem, números completos e link para abrir o post.
- Melhores e piores posts da marca e dos concorrentes, em cards, com a regra da janela escrita na seção: só entram posts publicados dentro da janela do período, com o resultado que tiveram naquela janela. Post publicado antes da janela que ganhou curtida ou view dentro dela não aparece.
- Seção fixa de análise de 90 dias com o que fazer e o que não fazer. "Atualizar agora" e "Nova análise" disparam o trabalho dentro do painel e o resultado aparece na aba, sem voltar para a conversa.
- Metas de seguidores e views por semana são opcionais e só existem se o dono aprovar e salvar. Sem meta aprovada, os campos ficam zerados.

## 15. Esteira e ClickUp

- A Esteira é o pipeline de gravação: Gravar, Gravado, Editado, Postado. Os cards não mostram o texto do roteiro. O roteiro completo só aparece ao clicar para abrir o card.
- Cada card da Esteira tem Editar e Excluir. Excluir apaga de vez, com confirmação, sem lixeira e sem ir para outra aba.
- O card da Esteira tem campo de link da música, clicável, e mostra o estado do envio e o link da tarefa criada.
- Integração com o ClickUp, nos dois sentidos, opcional. O Trello fica em aberto como alternativa.
  - Ideias que vêm do ClickUp: na aba Ideias, o cartão "Ideias que vem do ClickUp" permite escolher a lista fonte, salvar e pedir a leitura. Tarefas lidas dentro do painel entram como ideias para aprovação, com origem "Do ClickUp", montadas com título, descrição, materiais, música, quem grava, pesquisa e link da tarefa, sem duplicar o que já foi importado.
  - Ideia para a Esteira vai para o ClickUp: quando uma ideia vai para a Esteira, a Muse cria a tarefa no ClickUp marcando quem grava, com a descrição completa e o link da música. O cartão de envio na Esteira permite escolher a lista que recebe as tarefas de gravação.
- A conexão do ClickUp usa token pessoal da API, gerado no ClickUp em avatar, Settings, Apps, API Token, Generate. O token entra só pelo fluxo seguro da Muse, nunca no chat e nunca na tela do painel.

## 16. WordPress e blog

- O destino do blog é o WordPress, não outra plataforma. Cada post do blog precisa de título, notícia completa com fonte e análise em estilo de projeto, categoria e capa sem seta.
- Dois fluxos, os dois opcionais e pendentes de conexão e teste:
  - Automático: na aba Automações, ligar o envio automático de todas as notícias do Radar para o blog.
  - Por post: no passo 1 do fluxo de publicar, selecionar o Blog WordPress junto com as redes. Quando selecionado, sobe a capa como imagem destacada e o texto em estilo de blog.
- Conexão do WordPress por login de administrador, via API REST, ou via Git, conforme a hospedagem da nova conta. O envio fica registrado como pendente até a conexão e um teste de publicação passarem. Nunca prometer publicação automática até o teste passar.
- WordPress tem dois tipos e a conexão muda conforme o tipo: WordPress.com, o site hospedado neles, já tem servidor MCP embutido e conecta com login OAuth, sem plugin; WordPress na hospedagem própria conecta pelo plugin oficial gratuito MCP Adapter com senha de aplicativo (Application Password), ou pela API REST com senha de aplicativo. Na aba Conectores, as duas rotas aparecem rotuladas no mesmo card, ver seção 5.
- O blog aparece no fluxo de publicar como destino, não como rede social. O post do blog sai primeiro, depois as redes com resumo e link para o blog.

## 17. Newsletter

- A newsletter fica dentro do painel, como uma aba, não como página separada fora. Tudo da newsletter fica dentro da própria aba: edição da semana, prévia do e-mail, lista de e-mails, agendamento semanal e automação de envio.
- A edição da semana é o resumo das notícias mais relevantes publicadas nos últimos 7 dias. A prévia mostra como o e-mail vai ficar, no visual da marca.
- A lista de e-mails começa vazia. Os e-mails chegam por arquivo ou lista colada no chat, sem limite prático de quantidade no envio para a Muse. O limite de envio é o do provedor de e-mail: conta comum de Gmail envia cerca de 500 por dia. Para listas grandes, usar ferramenta própria de newsletter.
- Agendamento semanal: dia da semana e hora configuráveis dentro da aba. Com a automação ligada, a Muse prepara a edição naquele dia e hora e deixa na aba para aprovação. Nada é enviado sem aprovação.
- Aprovar envia dentro do painel. Se o envio falhar, "Enviar agora" tenta de novo na própria aba. O e-mail remetente é variável de instalação: Gmail, Hotmail, Outlook ou outro e-mail conectado. Sem e-mail conectado, a aba mostra isso sem fingir que enviou.

## 18. Automações

- A aba Automações lista as automações do sistema e as personalizadas. Automação do sistema só pode ser ligada ou desligada, não apagada.
- Automações do sistema, com o estado inicial ilustrativo:
  - Resposta a comentários com palavra-chave: desligada, configuração zerada. O texto guardado pode ainda mencionar comunidade, mas a configuração está vazia e a automação não faz nada.
  - DM de boas-vindas a seguidores novos: ligada. Mensagem definida pelo dono, sem menção a comunidade. O texto exato é variável de instalação.
  - Story em toda publicação: ligada. Texto curto, capa adaptada para 9:16, adesivo de link para o post.
  - Radar para o blog WordPress: desligada até a conexão e o teste passarem. Quando ligada, envia as notícias automaticamente para o blog.
  - Varredura do Radar a cada 4 horas, 6 vezes por dia, para economizar token e relatório semanal de segunda às 8h: agendamentos do próprio painel, silenciosos, sem mensagem na conversa.
- A automação da newsletter fica dentro da aba Newsletter, não na aba Automações.

## 19. Regras

- A parte de regras fica em forma de tabela na aba Regras, editável por ali. Textos longos são cortados: só itens curtos, incluindo a nota curta de que nada é publicado automaticamente.
- A Muse só faz o ajuste final nas regras quando o dono pedir.

## 20. Configurações

- Campos: handle da conta, nome do perfil, linha da bio, CTA, palavra-chave, link da comunidade, meta de seguidores, meta de views, ritmo de publicação, regra de pessoa por tema, agendador configurado, listas do ClickUp.
- CTA, palavra-chave e link da comunidade ficam vazios e não aparecem nas telas. Metas ficam zeradas até o dono aprovar e salvar.
- A regra de ritmo diz que não há limite de publicação. Qualquer valor antigo de posts por semana que conflite com essa regra precisa ser removido, não exibido.
- A regra de pessoa por tema diz quem cobre o quê: a pessoa técnica e a pessoa comercial, com os temas de cada uma. É variável de instalação, com os nomes e os @ da nova conta.

## 21. Design

- Tema claro e tema escuro. No tema escuro, o fundo fica preto, para dar mais contraste no dashboard.
- Tipografia com hierarquia de verdade: textos e títulos maiores, texto pequeno de apoio continua pequeno. Sombras reforçadas em três camadas nos cards, no modal e nos botões, cantos mais arredondados, sombra embaixo do texto dos títulos de seção e dos números grandes.
- Fonte da interface e fonte dos carrosséis são variáveis de instalação. No Exemplo ilustrativo, Satoshi na interface e Inter nos carrosséis, ambas propostas, não confirmadas como marca.
- Em celular, a barra de abas rola na horizontal. É comportamento conhecido, não defeito a corrigir nesta importação.

## 22. Dados

- O esquema completo dos dados está em `ESQUEMA-DADOS.md`: configurações, automações, carrosséis e slides, ideias, notícias do Radar, virais e perfis acompanhados, publicações, fotos, Analytics e insights, newsletter, ClickUp e comunidade.
- A nova instalação começa com o que a detecção encontrou na conta nova e a pessoa confirmou, ver seção 27: configurações, identidade visual, estilo de carrossel, concorrentes e ferramentas já ligadas. As ideias, as notícias do Radar, os virais e as publicações começam vazios, para a Muse preencher com a análise da conta nova. Nada de dado real da marca de exemplo é importado: sem carrosséis, sem ideias, sem notícias, sem virais e sem publicações da conta original. As automações do sistema começam com o estado padrão, e a pessoa confirma ou muda na importação.

## 23. O que NÃO existe neste painel

- Sem Calendário Editorial. Telegram só na aba Comunidade, para publicar em grupos e canais. Sem comunidade. Sem CTA fixo, sem palavra-chave e sem automação de resposta por palavra-chave.
- Sem criação automática de conteúdo. Sem publicação automática sem aprovação. Sem agendamento automático pelo painel, exceto a entrega de post aprovado ao agendador.
- Sem limite de publicação. Sem metas salvas sem aprovação do dono. Sem fonte na legenda. Sem travessão em lugar nenhum. Sem barra nos títulos de carrossel.

## 24. Telegram na aba Comunidade

- A aba Comunidade gerencia publicações em grupos e canais do Telegram, via robô do BotFather, gratuito e direto.
- O dono cria o robô no Telegram pelo BotFather, que é o robô oficial do Telegram para criar robôs. O token do robô é variável de instalação, perguntado na importação, e entra só pelo fluxo seguro da Muse, nunca digitado na tela do painel e nunca salvo em texto no pacote.
- O painel mostra os grupos e canais ligados ao robô, e publica o conteúdo aprovado neles, com o estado de cada envio.
- Instagram e WhatsApp não publicam em grupos por fora. Só o Telegram publica em grupos e canais por fora, e isso precisa estar explicado de forma simples na aba Comunidade e na aba Conectores.
- O Telegram continua fora de CTA, fora de palavra-chave e fora da DM de boas-vindas. Nada de link de Telegram em CTA, automação de palavra-chave ou DM.
- Se o Telegram não estiver conectado, a aba Comunidade mostra só a fila de comentários, DMs e seguidores novos, e avisa que a publicação em grupos e canais está pendente de conexão.

## 25. Checklist de importação

Na nova conta, antes de dizer que está pronto, conferir:

- [ ] A detecção rodou e mostrou o que encontrou na conta nova: Instagram, posts, identidade visual, estilo de carrossel, marca e conectores.
- [ ] A pessoa confirmou ou ajustou cada item da lista de confirmação, e viu o carrossel de exemplo no estilo detectado.
- [ ] Só o que a detecção não encontrou foi perguntado, e ficou marcado como pendente ou preenchido na hora.
- [ ] Todas as variáveis de `VARIAVEIS.md` confirmadas ou ajustadas e aplicadas.
- [ ] Instagram e Facebook conectados e testados com leitura.
- [ ] Agendador escolhido (mLabs, WoopSocial ou outro) conectado, ou marcado como pendente com as redes fora da Meta avisadas como pendentes.
- [ ] Meta Ads conectado, ou marcado como pendente.
- [ ] ClickUp ou Trello conectado, ou marcado como opcional e pendente.
- [ ] WordPress conectado por login ou por Git, com um post de teste publicado, ou marcado como pendente.
- [ ] Telegram conectado com o token do robô do BotFather, ou marcado como opcional e pendente.
- [ ] E-mail remetente da newsletter definido.
- [ ] Aba Conectores mostrando o estado real de cada conector, com a explicação do que a Muse faz sozinha e do que precisa de ferramenta externa.
- [ ] Publicar até aparecendo como selo "Sugestão da Muse", sem campo de edição.
- [ ] Fluxo de publicar em 3 passos, com o botão Publicar só no passo 3 e o cancelamento voltando ao passo 1.
- [ ] Carrossel de teste criado com um clique a partir de uma notícia, no modelo aprovado, com até 7 cards.
- [ ] Nenhum travessão em nenhuma tela, roteiro, slide ou legenda.
- [ ] Arroba certo em rodapé, preview, PNG final e legendas.

## 26. Linguagem simples, para qualquer pessoa usar

Quem vai usar este painel nem sempre é uma pessoa técnica. Pode ser outra pessoa, sem conhecimento técnico. Por isso, tudo no painel e neste pacote precisa ser explicado de forma fácil e bonita.

- Cada conector, cada variável e cada passo tem uma explicação simples com três coisas: o que é, para que serve e o que acontece se não conectar ou não preencher.
- Sem palavra difícil. Sem termo técnico sem explicação. Se um termo técnico for inevitável, explicar do lado, com palavras do dia a dia.
- O LEIA-ME e a aba Conectores precisam ser entendidos por qualquer pessoa. A pessoa precisa conseguir instalar e usar o painel só lendo, sem precisar perguntar para ninguém.
- Os textos do painel seguem a mesma regra: frases curtas, diretas e gentis. Erro ou aviso sempre diz o que aconteceu e o que fazer, em linguagem simples.

## 27. Importação inteligente em 3 passos

Quando alguém instala o painel em uma conta nova, a Muse não faz perguntas em branco. Ela primeiro olha o que já existe na conta nova, mostra tudo que encontrou, e a pessoa só confirma se é exatamente isso ou ajusta. Só o que não for encontrado vira pergunta.

### Passo A: detecção automática

Na instalação, a Muse lê tudo que já existe na conta nova, e também o que é público sobre a marca, mesmo quando a pessoa nunca usou o painel e tem pouca coisa conectada, ou nada conectado. A detecção cobre absolutamente tudo que é importante, não só o Instagram e os carrosséis.

Com conexão, a Muse lê tudo que está ligado:

- A conta do Instagram conectada: nome do perfil, bio, arroba, foto do perfil e link do site.
- Os posts recentes do Instagram, os últimos 10 carrosséis, imagens e reels: cores, fontes, estilo de capa, quem aparece, textos, hashtags e ritmo de publicação.
- O estilo de carrossel que a pessoa já vem fazendo: capa, slides do meio, último card, palavras de destaque e rodapé.
- A marca: nome, site, blog e logo.
- As ferramentas já ligadas na conta nova: agendador, ClickUp ou Trello, WordPress, Meta Ads, e-mail da newsletter e Telegram.
- Os concorrentes e perfis acompanhados: perfis que a conta segue e concorrentes salvos no agendador.
- A lista de e-mails da newsletter, se já existir, e as listas do ClickUp ou do Trello, se já existirem.
- O histórico da conta: publicações antigas, análises e relatórios que já existem, tarefas e roteiros antigos, edições antigas da newsletter.

Sem conexão, a Muse aprende com o que é público:

- O perfil do Instagram e os posts: o que a marca fala, os temas que mais aparecem, o tom das legendas, as hashtags e as palavras que mais se repetem.
- O site da empresa e o blog: o que a empresa faz, para quem ela trabalha, a página sobre a empresa, os textos e os posts do blog.
- As páginas públicas da marca: outras redes, menções e o que já existe publicado sobre ela.
- O histórico público: os posts antigos do Instagram e do blog, que mostram como a marca cresceu e o que ela já fez.

Com isso a Muse entende também:

- O SEO e as palavras-chave da marca: as palavras que aparecem nas legendas, nas hashtags, na bio e no site, e que fazem a marca ser encontrada.
- O que é importante para aquele tipo de marca: os temas que ela mais fala, os assuntos que os seguidores mais comentam e o que faz a marca ser diferente. No exemplo de uma consultoria de e-commerce, margem, precificação, frete e vendas em marketplace.
- A identidade completa: nome, cores, fontes, logo, jeito de falar, frases e posicionamento.
- Os concorrentes: quem fala do mesmo assunto, quem a conta segue e quem aparece junto nos mesmos temas.
- O histórico da pessoa, da marca e da empresa: quem são as pessoas por trás, há quanto tempo a marca existe, o que ela já fez e como ela chegou até aqui.

A Muse nunca inventa nada. Se um item não aparecer nem na conexão nem no que é público, aí ela pergunta, só aquele item, na hora da confirmação.

Nada é detectado agora, neste pacote. A detecção acontece na hora da instalação, na conta nova. Nenhum dado real da conta original vai no pacote.

### Passo B: confirmação

A Muse mostra tudo que encontrou em uma tela de confirmação, em linguagem simples, item por item, com o que é, para que serve e o que acontece se mudar. A pessoa só confirma se é exatamente isso ou ajusta cada item. Junto com a confirmação, a Muse mostra um carrossel de exemplo gerado no estilo detectado, com capa, 2 ou 3 slides do meio e último card, sobre um tema real e recente da conta, para a pessoa ver como o painel vai gerar os carrosséis naquele estilo antes de confirmar.

Se a conta nova já tem tudo pronto e conectado, a importação só pega tudo que já tem e pede a confirmação. Nada é perguntado de novo.

### Passo C: instalação

Depois da confirmação, a Muse aplica o que foi confirmado e monta o painel com as 13 abas, as duas skills e os conectores no estado que encontrou. O que ficou pendente aparece como pendente na aba Conectores, sem fingir que funciona.

### Se a detecção não encontrar nada

Se a Muse não encontrar um item, aí sim ela pergunta, só aquele item, na hora da confirmação. O item fica marcado como pendente até a pessoa responder ou conectar. A instalação não trava por causa de um item que falta: o painel monta com o que foi confirmado e o resto fica pendente para configurar depois.

## Ajustes de uso e visual

- Story de divulgação do post sai com link clicável para o post do feed, como figurinha de link. Se o agendador usado não anexar figurinha de link no story, o story sai pela rota direta da rede, logo depois que o post entra no ar. Agendando, o story aguarda o post e uma conferência periódica do painel publica com link. A prévia do story aparece antes de publicar, e o resultado fica gravado no card do post publicado, sem fingir link que não foi.
- A imagem do story é sempre exatamente 1080 pixels de largura por 1920 de altura, em todos os caminhos: prévia, story junto do feed, story de post agendado, retentativa em post já publicado e imagem única. Gera arquivo novo nesse tamanho, com a capa sem seta inteira e centralizada sobre fundo preto, confere as dimensões antes de enviar e nunca sobe a capa 1080 por 1350 como está nem versão cortada para preencher.
- Colaboração no Instagram: no passo de marcar pessoas, além da marcação normal, existe a opção de entrar como colaborador, quando a rota de publicação permitir. Se não permitir, isso aparece claro nesse passo.
- Post publicado mostra as redes onde foi, com data, hora e link, e as redes onde não foi, com opção de publicar nelas. Vale também para post já publicado antes, incluindo publicar o story com link quando o story saiu sem link, sem republicar o feed.
- Último passo do fluxo de publicar tem um botão só de publicar, com a escolha Agora ou Agendar no mesmo lugar.
- Em Ideias, os botões de funções ficam no topo e embaixo só os botões de aba: Curadoria pronta e Banco de ideias. Mandou criar o post a partir do Banco, a ideia sai do Banco na hora e segue o percurso sem duplicar. O alerta de notícia pronta da pesquisa é verde e some sozinho quando a ideia vira post, é removida ou já foi decidida.
- Fora Busca de Virais, Posts e Esteira, todas as caixas nascem fechadas com setinha de abrir e fechar: notícia e conteúdo mostram título e informações principais, função mostra só o título. O painel lembra no aparelho o que ficou aberto.
- Em Busca de Virais, os perfis acompanhados ficam em botão no topo, abrindo pela lateral. Na Esteira, a função do sistema de tarefas fica em botão no topo, abrindo pela lateral. No Radar, a caixa de alertas tem setinha de abrir e fechar.
- Em Posts, todo post, inclusive aprovado e já publicado, tem descartar e excluir iguais aos da fila de publicar, com confirmação e sem apagar nada nas redes.
- Visual limpo e objetivo, com o cuidado maior no Analytics: hierarquia clara, números em destaque, gráficos com legenda, listas e rankings legíveis, sem tirar dado e sem mudar número.
- Em Conectores, conectado mostra "Desconectar" e desconectado mostra "Conectar", nunca "Reconectar". Tudo funciona clicando dentro do painel, com resultado ou erro na própria aba; nada volta para a conversa. GitHub não aparece na aba. A seção MCP e APIs reúne as conexões de API e MCP, o WordPress nos dois tipos, as Outras IAs e o espaço Novo conector, ver seção 5.
- Aprovações só mostra post pronto aguardando aprovação. Esteira, Ideias, Radar, rascunho e geração não entram na aba.
- O painel não recarrega sozinho nem fica buscando dados em loop. Nada de consulta periódica permanente em qualquer aba: o fim de uma pesquisa, varredura ou geração avisa o painel na hora, e consulta repetida só existe enquanto algo está rodando de verdade, com teto de tempo para um estado travado em "rodando" nunca manter busca eterna, nem em aba escondida. Cada ação e cada rotina de fundo atualiza só as listas que mudaram, nunca o painel inteiro nem apaga o cache das outras abas. As abas visitadas continuam montadas: card aberto, texto digitado em formulário e posição de rolagem são preservados ao trocar de aba e voltar. A aba aberta fica salva no aparelho, então um reload de verdade volta para onde a pessoa estava, não para a primeira aba. Refreshes legítimos continuam, como a conferência de posts agendados e a fila automática, atualizando só o que afetam.
- A mesma imagem devolve sempre o mesmo endereço enquanto ele for válido: gerar endereço novo de imagem a cada leitura faz todos os cards redesenharem e todas as imagens recarregarem a cada atualização de fundo, que é o "painel atualizando sem deixar usar". Aba escondida não busca dados, lista grande não renderiza tudo de uma vez, e item preso em estado de publicação antiga é liberado com erro visível no card, sem republicar e sem perda silenciosa.
- Ajuste de post executa de verdade: o botão é "Fazer ajuste", nunca só "Salvar pedido". Ao clicar, o post fica bloqueado, sem publicar, agendar ou iniciar outro ajuste, o card mostra "fazendo ajuste" com andamento, e o ajuste roda pelo caminho de geração normal, no modelo travado, com revisão do texto antes de ficar pronto. Durante o ajuste existe o botão "Parar ajuste", que cancela de verdade, desbloqueia o post e mantém a versão anterior intacta se não tiver terminado, recusando escrita tardia da geração cancelada. Erro aparece no card, com retentativa.
- Ciclo de vida limpo: depois de publicado ou agendado, o post sai de Posts e de Aprovações e não aparece mais no Radar nem em nenhum outro lugar, ficando somente em Postados, com dia, hora, redes e link. Descartado e apagado seguem o mesmo caminho, só no registro final deles. A notícia por trás também não volta: nada de reaparecer no Radar, em Ideias ou em qualquer fila depois que o post foi publicado, agendado, descartado ou apagado.
- Texto nunca sai em bloco único em nenhuma rede social. Cada rede recebe o texto arrumado em parágrafos separados por linha em branco: legenda com gancho, explicação, contexto, ações, chamada em parágrafo próprio, fonte separada e hashtags no final; LinkedIn em parágrafos curtos com link em linha própria; Telegram com título, explicação e link sozinho na última linha; X com título, descrição e link separados por quebra de linha dentro do limite; TikTok com gancho, descrição e hashtags separadas. Um formatador único serve para a prévia e para o envio, então o texto mostrado no painel é exatamente o texto publicado, com as quebras de linha preservadas da geração até o despacho.
