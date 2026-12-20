# Changelog

## 1.3.4 – treinamento do ajudante do caçador

- Corrigido: caçadores não conseguiam treinar o ajudante ("SpellRankUp foi bloqueado" em "Treinar")
- Treinamento do ajudante: graus que o ajudante já conhece ficam ocultos, os demais são agrupados

## 1.3.3 – nível de profissão no instrutor

- Corrigido: o nível de profissão (p. ex. Alquimista Aprendiz) no topo do instrutor de profissão sumia quando o que já foi aprendido estava oculto

## 1.3.2 – lista do instrutor após aprender

- Corrigido: depois de aprender uma categoria com um instrutor, linhas podiam mostrar "Desconhecido" até reabrir a janela; instrutores de profissão não são mais alterados

## 1.3.1 – ícone de comparação com dano Sagrado

- Corrigido: no cliente alemão, feitiços de dano Sagrado como Consagração mostravam o ícone de cura

## 1.3.0 – barras, macros e comparações

- Novo: a janela "Verificar barras" (engrenagem na página do grimório ou `/spellrankup check`) lista graus antigos nas suas barras – clique esquerdo substitui, clique direito mantém um grau, "Substituir tudo" (`/spellrankup fix`)
- Novo: Shift + roda do mouse num botão de ação troca entre os graus que você conhece – também em botões de macro – com uma pequena animação de seta
- Novo: opcionalmente, novos graus também substituem graus antigos nas suas macros (desligado por padrão, `/spellrankup undo` restaura)
- Novo: graus que você pode aprender agora mostram uma comparação antes/depois com ícones de dano, cura, escudo e custo
- Novo: as dicas de feitiços mostram o próximo grau com nível e preço, também em botões de ação e de macro
- Novo: seu ouro na página do grimório – preços que você não pode pagar ficam em vermelho; a engrenagem abre as configurações
- Corrigido: um novo grau é substituído mesmo que o jogo informe o texto do grau um pouco depois

## 1.2.1 – o grimório lembra a página

- Corrigido: se a página "Graus no instrutor" foi a última aberta, o grimório volta a abrir nela, como acontece com as abas da Blizzard

## 1.2.0 – graus no instrutor

- Nova aba no grimório com página própria: todos os graus por nível com preços, uma linha do tempo com seu progresso de XP e os feitiços aprendidos e não desejados
- Os níveis das nove classes e quase todos os preços estão incluídos – não é preciso visitar um instrutor antes
- Com as habilidades de ajudante do caçador e os grimórios do bruxo
- "Não aprender" por personagem com clique direito; no instrutor, esses feitiços vão para a aba "Ocultos" e não são aprendidos sem querer
- O instrutor e o treinador de ajudantes mostram só o grau mais baixo não aprendido; os superiores podem ser expandidos
- Seta de subida de nível nos feitiços do grimório, ícone de aviso no botão do grimório e mensagem no chat ao subir de nível
- Feitiços aprendidos podem ser arrastados da nova página para as barras de ação; `/spellrankup train` mostra os graus no chat
- Corrigido: a mensagem de combate não aparece mais a cada mudança de forma, e graus conhecidos não contam mais como recém-aprendidos
- Corrigido: a animação de voo também aparece quando o próprio jogo substitui o grau

## 1.1.0 – animação

- Animação de voo como ao aprender um feitiço novo: o ícone aparece no instrutor (ou no meio da tela), voa até o botão de ação e o faz brilhar
- `/spellrankup anim` liga ou desliga a animação

## 1.0.0 – primeira versão

- Graus de feitiços recém-aprendidos substituem automaticamente o grau antigo nas suas barras de ação
- Espera o fim do combate; `/spellrankup on|off`
