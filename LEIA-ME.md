# LEIA-ME: Painel de Instagram (modelo portátil)

## O que é este pacote?

Este pacote é uma cópia do Painel de Instagram da Neo Criativa, pronta para levar para outra conta ou para outro cliente. Com ele, dá para montar um painel igualzinho, só trocando as informações da marca nova: o nome, as cores, o Instagram, os concorrentes e as ferramentas.

O painel original é um aplicativo da Muse, com os dados salvos dentro dele. Este pacote NÃO tem o painel pronto e NÃO tem nenhum dado real da conta original: sem e-mail, sem senha, sem código secreto, sem número real de seguidores. Tudo que é da Neo aparece como `[EXEMPLO]`, para você trocar na instalação.

## O que a Muse faz sozinha, sem conectar nada de fora?

Leia isto antes de conectar qualquer coisa. É o ponto mais importante do pacote:

- A Muse, sem conectar nada de fora, já publica no Instagram, no Facebook e em tudo que é da Meta. Publicar e agendar nessas redes não precisa de ferramenta externa. É só conectar a conta da Meta na Muse.
- As redes fora da Meta precisam de uma ferramenta externa, que a gente chama de agendador: TikTok, LinkedIn, YouTube e qualquer outra rede fora da Meta. Para essas, o painel entrega o post aprovado para o agendador.
- O agendador pode ser trocado. As opções são: mLabs, WoopSocial ou outro. O mLabs é OPCIONAL, não é obrigatório. Na conta pessoal do dono não tem mLabs, e o painel funciona sem ele.
- O WoopSocial (woopsocial.com) é uma ferramenta gratuita para agendar e publicar posts, usada pelo dono na conta pessoal dele. O plano free tem 2 contas e posts ilimitados, e cobre 9 redes, incluindo Instagram, Facebook, TikTok e LinkedIn.
- Sem agendador conectado, as redes fora da Meta ficam como pendentes no painel, sem fingir que publicaram.
- Outras ferramentas também ficam em aberto e são opcionais: Trello no lugar do ClickUp para organizar tarefas e roteiros, Hotmail e Outlook no lugar do Gmail para enviar a newsletter, e Git como uma forma de conectar o WordPress e de guardar o painel.
- O Telegram é um conector opcional e gratuito: ele publica o conteúdo aprovado em grupos e canais do Telegram, pela aba Comunidade, usando um robô criado no BotFather, que é o robô oficial do Telegram para criar robôs. O Instagram e o WhatsApp não publicam em grupos por fora, só o Telegram. Se o Telegram não estiver conectado, a aba Comunidade mostra só a fila de comentários, DMs e seguidores novos.

## O que tem dentro deste pacote?

- `PROMPT.md`: a receita completa do painel, como ele é hoje. É o documento principal para montar o painel na conta nova.
- `VARIAVEIS.md`: a lista de confirmação da instalação. A Muse preenche cada item com o que encontrou na conta nova e você só confirma ou ajusta. Só o que não for encontrado vira pergunta.
- `IDENTIDADE.md`: a ficha da marca, com os dados da Neo como exemplo e marcados para trocar.
- `MODELO-CARROSSEL.md`: o modelo de carrossel aprovado, com os dados da Neo como exemplo.
- `PALAVRAS-CHAVE-SEO.md`: a lista de palavras-chave para as legendas, com os dados da Neo como exemplo.
- `ESQUEMA-DADOS.md`: o desenho dos dados do painel, com os campos e exemplos inventados. É um documento técnico, para quem vai montar o painel.
- `skills/carrossel-neo/`: o passo a passo para criar carrosséis no modelo aprovado.
- `skills/roteiros-humanizados/`: o passo a passo para escrever roteiros de vídeo de 60 a 90 segundos.
- `conectores/README.md`: a lista de tudo que o painel pode conectar, explicada com palavras simples: o que é, para que serve e o que acontece se não conectar.
- `conectores/CONECTOR-CLICKUP-EXEMPLO.md`: um exemplo de como um conector é documentado.
- `push-para-github.sh`: um programinha que cria o repositório no GitHub e envia o pacote, quando você já estiver com o login feito no GitHub.
- `.gitignore`: um arquivo que impede que senhas e códigos secretos entrem no GitHub por acidente.

## Passo 1: guardar o pacote no GitHub

O GitHub é um lugar na internet para guardar arquivos e compartilhar. O repositório é como uma pasta dentro do GitHub, onde o pacote fica guardado. Você precisa de uma conta no GitHub e do programa `gh` instalado na máquina. Nesta máquina, `gh` e `git` já existem, mas ninguém fez login ainda.

1. Faça login no GitHub no terminal, que é a tela preta de comandos:

```text
gh auth login
```

Escolha GitHub.com, HTTPS, e autentique no navegador quando o comando pedir. Não cole nenhum código secreto no chat e não guarde código secreto em arquivo do pacote.

2. Com o login feito, entre na pasta do pacote e rode o programinha:

```text
cd ~/workspace/painel-export-github
bash push-para-github.sh
```

Ele cria o repositório com o nome padrão `painel-instagram-portatil`, guarda a primeira versão e envia tudo. Para outro nome, passe o nome junto:

```text
bash push-para-github.sh meu-nome-de-repositorio
```

3. Se preferir criar o repositório à mão, crie um repositório vazio no site do GitHub e rode:

```text
cd ~/workspace/painel-export-github
git init -b main
git add .
git commit -m "Pacote portátil do Painel de Instagram"
git remote add origin https://github.com/SEU-USUARIO/SEU-REPOSITORIO.git
git push -u origin main
```

Troque `SEU-USUARIO` e `SEU-REPOSITORIO` pelos valores reais.

4. Sem login no GitHub, nada é publicado. O pacote continua pronto em `~/workspace/painel-export-github/` e o ZIP em `~/workspace/painel-export-github.zip`, para enviar por outro meio se precisar.

## Passo 2: montar o painel na conta nova da Muse

1. Na conta nova, abra uma conversa nova com a Muse e envie o `PROMPT.md` e o `VARIAVEIS.md` deste pacote.
2. A importação é inteligente e tem 3 passos. Primeiro, a detecção: a Muse lê tudo que já existe na conta nova, a conta do Instagram conectada, os posts recentes, a identidade visual, o estilo de carrossel, a marca, o SEO e as palavras-chave, os concorrentes, o histórico da marca e as ferramentas já ligadas. E quando tem pouca coisa conectada, ou nada conectado, ela aprende com o que é público: o perfil do Instagram, os posts, o site da empresa e o blog. Depois, a confirmação: ela mostra tudo que encontrou, em linguagem simples, com um carrossel de exemplo feito no estilo que ela detectou, e você só confirma se é exatamente isso ou ajusta o que quiser. Por fim, a instalação: ela aplica o que foi confirmado e monta o painel. Só o que a detecção não encontrar vira pergunta. Se a conta nova já tem tudo pronto e conectado, como a conta pessoal do dono, a importação só pega tudo que já tem e pede a confirmação.
3. A Muse monta o painel, com as 13 abas, e instala as duas skills.
4. Conecte cada ferramenta quando a Muse pedir, sempre pelo cartão seguro dela. Nunca cole código secreto, senha ou chave no chat:
   - Instagram e Facebook: pela conexão da Meta na Muse. É o que a Muse já faz sozinha.
   - Agendador: mLabs, WoopSocial ou outro, conforme a sua escolha. Se não tiver agendador, o painel deixa as redes fora da Meta como pendentes.
   - Anúncios da Meta: pelo Business Manager, para a aba de Tráfego Pago.
   - ClickUp: com o código pessoal, gerado no ClickUp em avatar, Settings, Apps, API Token, Generate. Ou Trello, se for a sua escolha.
   - WordPress: com o login de administrador, ou via Git, conforme a hospedagem.
   - E-mail da newsletter: Gmail, Hotmail, Outlook ou outro.
   - Telegram: com o token do robô criado no BotFather. O token é uma variável da instalação e entra só pelo cartão seguro da Muse. Se não conectar, a publicação em grupos e canais fica pendente.
5. Siga a lista de conferência no fim do `PROMPT.md` e confirme cada item no painel novo antes de dizer que está pronto.

### O que a detecção lê, com conexão e sem conexão

A detecção cobre tudo que é importante, não só o Instagram e os carrosséis.

Com conexão, a Muse lê tudo que está ligado: o Instagram, os posts, o estilo de carrossel, a marca, o SEO e as palavras-chave, os concorrentes, o histórico da conta, o agendador, o ClickUp ou o Trello, o WordPress, os anúncios, o e-mail da newsletter e o Telegram.

Sem conexão, a Muse aprende com o que é público: o perfil do Instagram e os posts, o site da empresa, o blog e as páginas públicas da marca.

Com isso ela entende o SEO e as palavras-chave da marca, o que é importante para aquele tipo de marca, a identidade completa, os concorrentes e o histórico da pessoa, da marca e da empresa. Se um item não aparecer nem na conexão nem no que é público, a Muse pergunta, só aquele item, na hora da confirmação. Ela nunca inventa nada.

## Passo 3: o que conferir depois de montar

- A detecção mostrou tudo que encontrou e você confirmou, com o carrossel de exemplo no estilo da conta.
- A aba Conectores mostra a situação real de cada ferramenta, com uma explicação simples do que a Muse faz sozinha e do que precisa de ferramenta externa.
- O "Publicar até" aparece como um selo com "Sugestão da Muse", sem campo para editar. Se vencer, o painel só avisa e libera publicar, sem bloquear.
- O fluxo de publicar tem 3 passos, com o botão Publicar só no passo 3, e o cancelamento voltando ao passo 1.
- Um carrossel de teste criado com um clique a partir de uma notícia, no modelo aprovado.
- Nenhum travessão em nenhuma tela, roteiro, slide ou legenda. Travessão é aquele traço comprido. Use ponto, vírgula ou dois-pontos no lugar.
- O arroba certo em rodapé, preview, imagem final e legendas.

## Segurança, em poucas palavras

- Nunca coloque código secreto, senha, chave ou e-mail real dentro dos arquivos deste pacote.
- O `.gitignore` do pacote bloqueia arquivos de senha e segredo. Se algum arquivo com segredo entrar por acidente, apague do histórico do GitHub antes de publicar, não só do arquivo atual.
- As senhas e os códigos ficam no cofre seguro da Muse, nunca em arquivo e nunca no chat.
