# SpellRankUp

[English](../README.md) · [Deutsch](de.md) · [Français](fr.md) · [Español](es.md) · [Português](pt-BR.md) · [Italiano](it.md) · [Русский](ru.md) · [한국어](ko.md) · [简体中文](zh-CN.md) · [繁體中文](zh-TW.md)

Aprendeu um novo grau de um feitiço? O SpellRankUp o coloca na hora nas suas barras de ação – em cada botão onde estava o grau antigo.

Ele também mostra quais graus esperam por você no instrutor: em uma página própria do grimório, com níveis e preços, para todas as classes.

Para **WoW Forever**, no idioma do seu cliente de jogo.

## Como funciona

- Quando você aprende um grau maior (subida de nível ou instrutor), todo botão de ação com um grau menor do mesmo feitiço recebe o novo grau.
- Como ao aprender um feitiço novo: o ícone aparece no instrutor (ou no meio da tela), voa até o botão e o faz brilhar.
- Nada mais é alterado: outros feitiços e itens ficam onde estão, macros só se você ligar (veja abaixo). Um grau menor colocado de propósito continua lá enquanto você não aprender um novo grau desse feitiço – ou para sempre, se você o mantiver (veja abaixo).
- Em combate, os botões são atualizados logo após o combate.
- **Verificar barras**: `/spellrankup check` (ou a engrenagem na página "Graus no instrutor") lista cada botão que ainda tem um grau antigo. Clique esquerdo substitui, clique direito mantém – graus mantidos nunca são substituídos, nem quando você aprende um grau novo. `/spellrankup fix` substitui todos de uma vez.
- **Shift + roda do mouse** num botão de ação troca entre os graus que você conhece (não em combate) – útil para usar graus menores. Para manter um grau menor ao aprender um novo, clique com o botão direito nele na janela de verificação. Num botão de macro, troca o grau escrito na macro. Uma pequena seta com o novo grau aparece sobre o botão.
- **Macros** (desligado por padrão; engrenagem ou `/spellrankup macro`): `Seta de Gelo(Grau 3)` passa para o novo grau quando você o aprende. `/spellrankup undo` desfaz a última mudança.

## No instrutor

- Seu grimório marca cada feitiço cujo próximo grau espera por você no instrutor: ele brilha, com uma seta verde de subida de nível.
- As dicas dos feitiços no grimório e nas barras de ação mostram o **próximo grau** com nível e preço, ou "Grau mais alto".
- Uma aba no grimório abre uma página própria, **"Graus no instrutor"**: uma linha do tempo de todos os níveis com o que você aprendeu, o que pode aprender agora e o que vem depois, com o preço por nível. A linha fica verde até os níveis alcançados e se enche de amarelo com seu XP até o próximo. Se o que você pode aprender abrange vários níveis, o total aparece no topo. Feitiços novos são marcados com **"Novo"**, os níveis podem ser recolhidos.
- A página mostra seu ouro: preços que você ainda não pode pagar ficam em vermelho, e ao passar o mouse sobre um nível você vê o total até ele. A engrenagem abre as configurações.
- Graus que você pode aprender agora mostram uma **comparação antes/depois** com seu grau atual, com um ícone para o que aumenta (espada = dano, cruz = cura, escudo = absorção, senão uma seta) e uma gota para o custo (por ex. +18 % / +12 %); a dica detalha.
- Ao rolar, **"Aprendidos"** fica sempre no topo e **"Não aprender"** embaixo; um clique mostra ou oculta as entradas. Clique direito num grau: não aprender / aprender de novo. Arraste os graus aprendidos para suas barras de ação, como nas páginas normais do grimório (não em combate).
- A aba mostra quantos graus estão esperando. Enquanto houver algo para aprender, um ícone de aviso aparece no botão do grimório na barra de menu. Ao subir de nível, o chat mostra as novidades no instrutor.
- **"Não aprender"** por personagem, com clique direito na página ou no instrutor (a dica mostra isso): o feitiço deixa de contar e some da lista do instrutor (a aba **"Ocultos"** do instrutor os mostra) – nada de ouro gasto sem querer.
- A janela do instrutor mostra apenas o **grau mais baixo ainda não aprendido** de cada feitiço; um botão na linha expande os graus superiores abaixo dele. As duas funções também estão disponíveis no **treinador de ajudantes**.
- As habilidades de ajudante do seu caçador também aparecem na página do grimório com os feitiços normais. Para bruxos, os **grimórios** dos demônios também aparecem ali. Evoque cada demônio uma vez para que o addon veja o que ele já sabe.
- **Não é preciso visitar um instrutor antes**: os níveis de todas as classes estão incluídos, assim como os preços de quase todos os graus (sem descontos de reputação). Quando um instrutor ou vendedor mostrar o preço real, ele será usado. Graus recebidos automaticamente ao subir de nível nunca aparecem como visita ao instrutor.

## Comandos

`/spellrankup on` · `/spellrankup off` · `/spellrankup` (status) · `/spellrankup anim` (animação liga/desliga) · `/spellrankup macro` (macros liga/desliga) · `/spellrankup wheel` (roda do mouse liga/desliga) · `/spellrankup check` (verificar barras) · `/spellrankup fix` (substituir todos os graus antigos) · `/spellrankup undo` (desfazer mudança nas macros) · `/spellrankup train` (lista no chat) – abreviado: `/sru`
