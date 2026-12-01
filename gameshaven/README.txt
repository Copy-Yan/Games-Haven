GAMESHAVEN - Loja de jogos online (PHP puro + MySQL, arquitetura MVC)
=======================================================================

SE APARECER "O banco de dados precisa ser atualizado"
-----------------------------------------------------
Isso significa que o banco ainda não tem as colunas desta versão. Não é
erro do site: rode o atualizar_banco.sql (instruções abaixo) e recarregue
a página. O site mostra essa mensagem em vez de erro fatal, e a checagem
só roda até o banco estar atualizado.

ATUALIZAÇÃO - já tem o banco "gameshaven" criado de antes?
-------------------------------------------------------------
Rode o arquivo atualizar_banco.sql (ele está nesta pasta) no phpMyAdmin:
selecione o banco "gameshaven", aba SQL, cole o conteúdo do arquivo e
clique em Executar. Não precisa apagar nada. O script é seguro de rodar
mais de uma vez: cada passo confere antes de alterar algo.

Ele adiciona as colunas que faltavam (jogos.capa, jogos.nota_critica,
usuarios.is_admin, nota_fiscal.id_criadores), corrige as restrições que
impediam o funcionamento (um pedido por usuário, uma doação por
doador/jogo, nota fiscal que exigia pedido e doação ao mesmo tempo) e
amplia telefone e conta bancária do criador.

Se preferir começar do zero, apague o banco e importe o database.sql
inteiro: o resultado é o mesmo.

PAINEL DO CRIADOR (novo)
----------------------------
Quem já é Criador (Perfil > Tornar-se um Criador) agora tem um link
"Painel do Criador" na tela de Perfil, com:
- lista dos jogos que ele mesmo cadastrou;
- "Adicionar Jogo", um formulário igual ao do admin, que salva o jogo
  direto na tabela "jogos" (o mesmo catálogo que a Home usa) e vincula
  o jogo ao criador pela tabela jogos_criadores (que já existia no seu
  schema e não estava sendo usada em lugar nenhum). Assim que o jogo é
  enviado, ele já aparece na página inicial para todo mundo.
Quem tenta acessar index.php?page=criador sem ser criador é mandado
para a tela de cadastro de criador.

PAGAMENTOS E DOAÇÕES (novo)
----------------------------
- O checkout (Carrinho > Fechar Pedido > Pagamento) agora valida de verdade
  os dados conforme a forma escolhida: Pix exige nome do cliente; Cartão de
  Crédito/Débito exige número, nome impresso, validade (MM/AAAA, não pode
  estar vencida) e CVV. Antes esses campos do cartão nem tinham "name" no
  HTML - eram digitados e ignorados. Nenhum dado de cartão é salvo no banco
  (não existe coluna pra isso, e é a prática correta); a validação só serve
  pra simular a aprovação, como no fluxo original.
- O botão "FAZER DOAÇÃO" do Carrinho estava indo para a Home (link solto,
  não fazia nada). Agora leva a uma tela "Fazer Doação" que lista os jogos
  com criador cadastrado; escolhendo um, abre um formulário igual ao de
  Pagamento (Pix ou Cartão), com o valor da doação editável pelo doador.
- O botão "Doar" dentro da página do jogo levava direto pra esse mesmo
  formulário de doação, em vez do antigo clique único que sempre doava
  R$10,00 fixos via Pix sem escolha de forma de pagamento.

DETALHAMENTO DOS JOGOS (novo, Painel do Criador)
----------------------------------------------------
O botão que antes era "Meus Dados de Criador" agora é "Detalhamento dos
Jogos". Ele mostra, pra cada jogo do criador:
- Compras: quem comprou, valor, forma de pagamento (Pix/Cartão) e data.
- Doações: quem doou, valor, forma de pagamento e data.
Em cada linha tem "Ver Nota Fiscal", que mostra (emitindo na hora, se ainda
não existir) a nota fiscal daquela venda ou doação - usando a tabela
nota_fiscal do seu schema original, que até então não estava sendo usada
em lugar nenhum. Um criador só consegue ver a nota fiscal de vendas/doações
dos próprios jogos (conferido no servidor, não só escondido na tela).

BUG CORRIGIDO: nota_fiscal exigia id_pedidos NOT NULL **e** id_doacoes NOT
NULL ao mesmo tempo - impossível emitir nota só de uma compra ou só de uma
doação, que é o caso normal. Corrigido via migração no final do
atualizar_banco.sql (mesmo tipo de ajuste já feito antes com Criadores/doacoes).

ADMIN - ADICIONAR E EDITAR JOGOS (nesta versão)
-----------------------------------------------
Os formulários de Adicionar Jogo e Editar Jogo seguem os campos do
GameStormy:
- Capa: envio de imagem (JPG, PNG, GIF ou WEBP, até 5 MB). Os arquivos
  ficam em public/uploads/capas/. Na edição, deixar o campo vazio mantém
  a capa atual; enviar uma nova substitui e apaga a antiga.
- Desenvolvedora e Publicadora: listas (dropdown) com os cadastrados.
  Se faltar alguma, use "+ Cadastrar nova desenvolvedora/publicadora"
  logo abaixo da lista.
- Tag: a mesma lista do GameStormy (Jogo, Destaque, Indie, RPG...).
- Nota crítica: de 0 a 10.
- Categorias e plataformas: caixas de seleção (várias).
Na lista de jogos (Painel Administrativo > Gerenciar todos os Jogos)
há os botões Editar e Remover. A capa aparece na lista, na Home e na
página do jogo. Jogos com vendas ou doações não podem ser removidos,
para manter o histórico.

A atualização do banco (atualizar_banco.sql) acrescenta a coluna tag
e cadastra plataformas e categorias iniciais, sem duplicar nada.

PERFIL (nesta versão, igual ao GameStormy)
------------------------------------------
Em "Meu Perfil" (ícone de usuário no topo) você pode:
- trocar a foto de perfil (JPG, PNG, GIF ou WEBP, até 2 MB). A foto
  aparece na tela de perfil e no ícone do topo do site. A foto antiga
  é apagada do servidor ao trocar.
- alterar nome de usuário, nickname, e-mail e data de nascimento. Nome,
  nickname e e-mail não podem repetir os de outra conta.
- trocar a senha. Para isso, informe a senha atual (o GameStormy não
  pede, mas aqui pedimos por segurança).
As fotos ficam em public/uploads/avatares/. A coluna usuarios.foto_perfil
é criada pelo atualizar_banco.sql.

VISUAL (nesta versão, baseado no GameStormy)
--------------------------------------------
O arquivo public/css/style.css foi redesenhado com a mesma paleta e
os mesmos componentes do GameStormy: navbar roxa com botões em pílula,
fundo cinza escuro, cards de jogo, painéis roxos com campos azul-claros,
botões arredondados, tabelas e alertas. As classes usadas pelas telas
continuam as mesmas, então nenhuma tela precisou ser reescrita.
O CSS anterior ficou guardado em public/css/style_anterior.css (não é
carregado pelo site). Para voltar ao visual antigo, troque o conteúdo
de style.css por ele.
Também corrigido: o rodapé mostrava "Gamestormy" como nome da marca; agora
mostra "GamesHaven".

ESTRUTURA DO CSS (nesta versão)
--------------------------------
O CSS fica separado por área em public/css/:
- base.css: cores, topo, rodapé, botões, alertas, painéis e tabelas.
  É carregado em todas as telas.
- auth.css: login, cadastro e tornar-se criador (classes auth-page e auth-card).
- home.css: página inicial (vitrine e cards de jogo).
- jogo.css: página do jogo.
- checkout.css: carrinho, pagamento, doação e confirmação.
- biblioteca.css: biblioteca do usuário.
- suporte.css: suporte (classes support-page e support-card).
- sobre.css: página sobre.
- perfil.css: meu perfil.
- admin.css: painel do admin e do criador.
- style_anterior.css: CSS original que veio no seu zip (não é carregado).
Cada tela carrega base.css e o arquivo da sua área. Para mudar a aparência
de uma tela só, edite apenas o arquivo dela.

ESTILOS (CSS separado por página)
---------------------------------
Cada página carrega dois arquivos em public/css/:
- base.css: cores, topo (menu e busca), rodapé, botões, painéis,
  alertas e tabelas. Usado por todas as telas.
- o CSS da própria página:
    login, cadastro e cadastro de criador  -> auth.css
    Home (vitrine e cards)                 -> home.css
    Página do jogo                         -> jogo.css
    Carrinho, doação, pagamento e pedido   -> checkout.css
    Biblioteca                             -> biblioteca.css
    Meu perfil                             -> perfil.css
    Suporte                                -> suporte.css
    Sobre                                  -> sobre.css
    Painel admin e painel do criador       -> admin.css
Para mudar a aparência de uma tela, edite só o arquivo dela. O arquivo
style_anterior.css é o CSS original do zip e não é carregado.

HOME: DESTAQUE E NOVIDADES
--------------------------
O bloco do topo da Home mostra o jogo em destaque (o de maior nota crítica;
se nenhum tiver nota, o mais recente), com capa, descrição, preço e botão
"Ver jogo". Ao lado, "Novidades da loja" lista os 3 lançamentos mais
recentes com miniatura. Para o destaque aparecer com imagem, cadastre a
capa do jogo no Painel Administrativo (ou no Painel do Criador).

BIBLIOTECA
----------
Os jogos da biblioteca usam os mesmos cards da Home (capa, título e
preço), e o card inteiro leva à página do jogo. Esse estilo fica no
base.css, então a Home e a Biblioteca sempre ficam iguais.

PAINEL DO CRIADOR: ADICIONAR JOGO
---------------------------------
O formulário de Adicionar Jogo do criador é igual ao do admin: capa com
envio de imagem, desenvolvedora e publicadora em lista (com link para
cadastrar uma nova), tag, nota crítica, categorias e plataformas. O
criador também pode cadastrar desenvolvedoras e publicadoras, pelos
mesmos links do formulário. Os jogos enviados por ele ficam vinculados
à sua conta e aparecem na Home para todos.

ENDEREÇO NO PAGAMENTO E NA DOAÇÃO
--------------------------------
O pagamento e a doação agora pedem o endereço, com os campos da tabela
enderecos: rua, número, complemento (opcional), cidade, estado (UF) e CEP
(8 dígitos). Ao enviar, o endereço é salvo na conta do usuário. Como a
tabela tem um endereço por usuário, enviar de novo atualiza o mesmo
registro, sem duplicar. Os campos vêm preenchidos com o que está no banco.

CEP AUTOMÁTICO (ViaCEP)
-----------------------
Na seção de endereço do pagamento e da doação, ao digitar o CEP (8 dígitos)
o site consulta a API pública do ViaCEP (https://viacep.com.br) e preenche
rua, cidade e UF. Depois o usuário confere e informa o número. A consulta é
feita pelo arquivo public/js/endereco.js, que já existia no projeto. Sem
internet ou se o CEP não existir, os campos continuam editáveis à mão.
O bairro é mostrado no aviso, mas não é salvo, porque a tabela enderecos não
tem essa coluna.

ÍCONE PEQUENO DO JOGO
---------------------
Além da capa, cada jogo pode ter um ícone pequeno (miniatura). O campo
"Ícone do jogo" é opcional, nos formulários de Adicionar e Editar do admin
e do criador (JPG, PNG, GIF ou WEBP, até 1 MB). O ícone aparece nas listas
da Home (Jogos em destaque, Mais jogados, Pré-Lançamentos e Novidades da loja)
e nas tabelas do painel do admin e do criador. Se o jogo não tiver ícone, a
lista usa a capa; se não tiver nenhuma das duas, aparece um quadrado cinza.
A imagem só é mostrada se o arquivo existir no servidor, então não aparece
mais ícone de imagem quebrada. A atualização do banco (atualizar_banco.sql)
acrescenta a coluna jogos.icone.

PESQUISA DE JOGOS
-----------------
A barra "Pesquisar jogo" do topo leva a uma página de resultados que mostra
só os nomes dos jogos encontrados (sem a vitrine da Home). Os jogos cujo
nome começa com o termo aparecem primeiro. A busca não diferencia maiúsculas
de minúsculas, e os caracteres % e _ são tratados como texto comum. Se o
campo estiver vazio, a página pede para digitar um nome. Cada nome leva à
página do jogo. Estilo em public/css/busca.css.

PRÉ-LANÇAMENTOS E RECÉM CADASTRADOS (Home)
------------------------------------------
A seção "Pré-Lançamentos" mostra jogos cuja data de lançamento ainda não
chegou. Como jogos novos costumam ser cadastrados já com data passada, essa
seção pode ficar vazia. Por isso, quando não houver pré-lançamento, a
seção mostra "Recém cadastrados": os 3 jogos enviados por último (admin ou
criador), do mais novo para o mais antigo. O título muda conforme o caso,
para não aparentar que é um pré-lançamento. A atualização do banco
(atualizar_banco.sql) acrescenta a coluna jogos.cadastrado_em.

LAYOUT DO PAGAMENTO E DA DOAÇÃO
-------------------------------
Dados (do comprador ou do doador) e Endereço ficam lado a lado. A forma de
pagamento ocupa a largura toda. O resumo do pedido (ou da doação) fica
centralizado, e os botões ficam no centro, ao final. Em telas estreitas, os
blocos voltam a ficar um embaixo do outro. Na doação, o resumo traz o nome
do jogo e o campo do valor. Estilos em public/css/checkout.css.

VALIDAÇÃO DE SENHA NO CADASTRO (ManageEngine PAM360)
--------------------------------------------------------
No cadastro, a senha é validada pela política de senhas da organização
no ManageEngine PAM360 (API Password Validator). A conta só é criada se a
senha for aprovada.

Para ativar:
1. Gere um AUTHTOKEN no PAM360 para um usuário com acesso à API.
2. Abra config/pam.php e preencha:
   - 'host' e 'porta' do servidor PAM360;
   - 'authtoken' (o token gerado no passo 1);
   - 'politica_nome' (nome da política de senha, ex.: Strong);
   - 'ativo' => true.
3. Escolha 'se_indisponivel':
   - 'bloquear' (recomendado): se o PAM360 não responder, o cadastro
     fica bloqueado até a validação voltar;
   - 'permitir': se o PAM360 não responder, o cadastro segue sem validar.

A consulta é feita pelo servidor (PHP), em includes/pam.php. O AUTHTOKEN
nunca chega ao navegador. Não há arquivo .js nem .json novo. Enquanto
'ativo' estiver false, o cadastro funciona sem consultar o PAM360.

Observações:
- A mensagem de recusa vem do próprio PAM360, no idioma configurado nele.
- O PAM360 recebe a senha digitada no cadastro, via HTTPS. Use https em
  produção e não ative 'verificar_certificado' => false, exceto em teste.
- Foi testado com um servidor simulado que segue a resposta documentada
  (message "Valid", status "Success" para senha aprovada). Confira o formato
  de recusa no seu PAM360 antes de usar em produção.

CARRINHO
--------
A miniatura de cada item no carrinho agora é o ícone do jogo (ou a capa, se
não houver ícone). Os botões de ação viraram caixas: "Escolher mais produtos"
(contorno), "Pagar Normalmente" (roxo) e "Fazer Doação" (rosa). Estilos em
public/css/checkout.css.

CLASSIFICAÇÃO ETÁRIA (filtro por idade)
---------------------------------------
Cada jogo tem uma classificação: L (livre), 10, 12, 14, 16 ou 18. O usuário só
vê os jogos com classificação igual ou menor que a idade dele, calculada pela
data de nascimento cadastrada. Por exemplo, quem tem 15 anos vê L, 10, 12 e 14.

- Visitantes (sem login) veem só os jogos L, porque a idade é desconhecida.
- Administradores não têm restrição, para poderem gerir todo o catálogo.
- O filtro vale na Home (todas as seções), na busca, na biblioteca e na
  Pagamento: jogos fora da faixa não aparecem. A página do jogo, adicionar
  ao carrinho e doar também são bloqueados, mesmo digitando o endereço direto.
- Se houver jogo fora da faixa no carrinho, o pagamento é bloqueado até ele
  ser removido.
- A regra está em includes/idade.php.

NOTAS FISCAIS (análise, detalhes e impressão)
---------------------------------------------
Emissão automática: ao concluir uma compra, a loja emite uma nota para cada
criador que tem jogos no pedido (somando só os itens dele). Ao concluir uma
doação, emite a nota da doação. A nota guarda um retrato dos dados na emissão
(comprador, forma de pagamento, endereço e itens), então continua correta
mesmo se o cadastro mudar depois.

Onde ver:
- Admin: painel administrativo > "Notas fiscais". Mostra todas as notas, com
  indicadores (quantidade, valor total, ticket médio, vendas e doações), filtros
  (tipo, forma de pagamento, período, número, criador), análise por forma de
  pagamento, por mês, por criador e jogos mais vendidos.
- Criador: painel do criador > "Minhas notas fiscais" (somente as dele).
- Detalhes: cada nota abre uma página com o documento completo (emitente,
  destinatário, itens com quantidade, totais e aviso). O botão "Imprimir /
  Salvar em PDF" gera a impressão em A4, sem menu nem rodapé do site.
- "Emitir notas pendentes" (admin): cria as notas que faltam para vendas e
  doações antigas.

Dados do emitente: preencha config/loja.php com os dados reais (razão social,
CNPJ, endereço e o aviso do rodapé).

Importante:
- A chave de acesso é simulada (44 dígitos, formato da NF-e). Ela NÃO é uma
  chave válida na SEFAZ, e o documento não tem validade fiscal. Para emitir
  nota oficial é preciso integrar com um emissor fiscal autorizado.
- A quantidade passou a ser gravada nos itens do pedido. Pedidos feitos antes
  dessa atualização ficam com quantidade 1 (a quantidade anterior não foi salva).
- Rode o atualizar_banco.sql deste zip para criar as colunas novas.

ESTRELAS NO FUNDO
-----------------
A área escura de cada página (.conteudo) tem estrelas e quadradinhos gerados
aleatoriamente ao abrir a página. O CSS fica em public/css/base.css (classes
.estrelas, .estrela e .ponto) e o script gerador fica no rodapé
(includes/footer.php), então todas as páginas ganham as estrelas sem edição
individual. Para mudar a quantidade, o tamanho ou as cores, edite o script
no rodapé (total, estrelas) e o CSS em base.css. As estrelas não aparecem na
impressão das notas fiscais.

METAS DE DOAÇÕES E DESCONTO POR DOAÇÃO
--------------------------------------
Metas do criador:
- O criador cria uma meta com um título, uma descrição e um valor alvo, em
  "Minhas metas de doações" (painel do criador).
- Os usuários apoiam a meta pela página "Metas de criadores" (menu de doações).
  Essas doações não dão desconto em jogos.
- Quando a meta chega ao valor alvo, ela fica "Atingida". Só então o criador
  pode criar um jogo no painel de adicionar jogo, escolhendo a meta que libera
  esse jogo. Cada meta libera um único jogo.
- Sem meta atingida, o formulário de adicionar jogo fica bloqueado para o criador.
  O admin não tem essa restrição.

Desconto por doação:
- Ao doar para um jogo, o usuário passa a ter, na compra desse jogo, um desconto
  igual ao valor doado. O desconto nunca passa do preço do jogo.
  Exemplo: doou R$ 20 num jogo de R$ 50 → paga R$ 30.
- O desconto aparece na página do jogo, no carrinho, no pagamento, no pedido e
  na nota fiscal (como "Descontos por doação").
- A regra fica em config/doacoes.php, em 'desconto_maximo_percentual' (100 =
  até o preço inteiro; 50 = no máximo metade do preço).

Importante:
- As doações e as compras de teste desta versão usam pagamento simulado.
- Antes de usar em produção, confirme com um profissional de direito e de
  contabilidade como tratar doações que geram desconto na venda do próprio jogo.
- Rode o atualizar_banco.sql deste zip para criar as tabelas e colunas novas.

REQUISITOS DE SENHA E FORÇA (zxcvbn)
-------------------------------------
Toda senha criada no site (cadastro e troca de senha no perfil) precisa ter:
- pelo menos 8 caracteres;
- pelo menos uma letra maiúscula;
- pelo menos uma letra minúscula;
- pelo menos um caractere especial (qualquer símbolo, ex.: ! @ # $ %).

Essas regras são verificadas no servidor (includes/senha.php), então não podem
ser contornadas pelo navegador. A mensagem de erro diz exatamente o que falta.

Força da senha: a biblioteca zxcvbn (https://github.com/dropbox/zxcvbn) analisa
a senha no navegador e mostra o nível Fraca, Média, Forte ou Super-forte, com
uma dica quando há algo a melhorar. Ela é só orientação: quem decide se a senha
é aceita são as regras acima. A biblioteca está em public/js/vendor/zxcvbn.js,
com a licença MIT em public/js/vendor/LICENSE.txt, e funciona sem internet.

Observação: o zxcvbn avalia a senha inteira (palavras comuns, sequências, datas,
repetições). Uma senha pode atender às regras e ainda ficar como "Fraca"; nesse
caso o site orienta, mas não bloqueia.

ADMIN PROVISÓRIO (primeiro acesso)
-----------------------------------
O banco vem com uma conta de administrador provisória:
- usuário: admin
- senha provisória: Havenadmin09
- e-mail provisório: admin@pendente.invalido (não recebe mensagens)

Ao entrar com essa conta pela primeira vez, o site obriga a troca:
- uma nova senha, que precisa cumprir os requisitos de senha e não pode ser a provisória;
- um e-mail real, que não pode estar em uso por outra conta.
Enquanto a troca não for feita, nenhuma outra página abre (só a tela de
primeiro acesso e a saída). Depois da troca, a senha provisória deixa de funcionar.

ATENÇÃO:
- A senha provisória está escrita neste zip e no arquivo atualizar_banco.sql.
  Quem a conhece pode entrar como administrador até a troca ser feita.
  Troque a senha logo após a instalação, antes de deixar o site público.
- A conta só é criada se não existir um usuário 'admin', um apelido
  'admin_provisorio' ou o e-mail provisório. Nenhuma conta existente é alterada.
- Para instalar, rode o atualizar_banco.sql deste zip (ou importe o database.sql).

PRIMEIRO JOGO DA LOJA: O Familiar da Bruxa
-------------------------------------------
Cadastrado pela migração 20 do atualizar_banco.sql (e já presente no database.sql).
- Criadora: Benicio. Preço: R$ 29,90. Classificação: L (livre).
- Tag: "Novo lançamento". Categorias: Cozy, Aventura, Indie.
  Plataformas: PC e Nintendo Switch. Lançado em 27/11/2026.
- Capa: public/uploads/capas/capa_familiar_da_bruxa.jpg
  Ícone: public/uploads/icones/icone_familiar_da_bruxa.jpg
- Meta de doações aberta: "Próximas aventuras da bruxa", R$ 200,00, sem doações.
  Não criamos doações fictícias: a meta começa zerada.

SUGESTÕES A REVISAR (não vieram do criador):
- Preço, tamanho (0,4 GB), requisitos mínimos e recomendados e a meta de R$ 200,00
  foram sugeridos por nós. Ajuste no painel do admin, se preferir.

PENDENTE ANTES DE RECEBER DOAÇÕES:
- A conta da Benicio tem dados provisórios: CPF 00000000000, telefone 0000000000,
  conta bancária "PENDENTE" e e-mail benicio@pendente.invalido. Troque pelos dados
  reais. Como a tela de criador ainda não tem edição desses dados, faça a troca
  pelo banco (phpMyAdmin) antes de liberar a conta.
- A senha provisória da Benicio está no atualizar_banco.sql. Ela é obrigada a trocar
  a senha e cadastrar um e-mail no primeiro acesso, mas troque também pelo banco se
  preferir enviar a senha por outro canal.
- A descrição do jogo agora aceita até 2000 caracteres (antes eram 250).

SEGUNDO JOGO DA CRIADORA BENICIO: Greenfall
--------------------------------------------
Cadastrado pela migração 21 do atualizar_banco.sql (e já presente no database.sql).
- Preço: R$ 39,90. Classificação: 16 (aparece só para usuários de 16 anos ou mais).
- Tag: "Novo lançamento". Categorias: Ação, Aventura, Terror.
  Plataformas: PC e PlayStation 5. Lançado em 27/11/2026.
- Capa: public/uploads/capas/capa_greenfall.jpg
  Ícone: public/uploads/icones/icone_greenfall.jpg
SUGESTÕES A REVISAR (não vieram da criadora): preço, classificação 16, tamanho
(1,2 GB) e os requisitos mínimos e recomendados.

TERCEIRO JOGO DA CRIADORA BENICIO: Astral Veil
------------------------------------------------
Cadastrado pela migração 22 do atualizar_banco.sql (e já presente no database.sql).
- Preço: R$ 34,90. Classificação: 10 (aparece para usuários com 10 anos ou mais).
- Tag: "Novo lançamento". Categorias: Aventura, RPG, Ação.
  Plataformas: PC e Nintendo Switch. Lançado em 27/11/2026.
- Capa: public/uploads/capas/capa_astral_veil.jpg
  Ícone: public/uploads/icones/icone_astral_veil.jpg
SUGESTÕES A REVISAR (não vieram da criadora): preço, classificação 10, tamanho
(2,5 GB) e os requisitos mínimos e recomendados.

QUARTO JOGO DA CRIADORA BENICIO: Ashes of Time
-----------------------------------------------
Cadastrado pela migração 23 do atualizar_banco.sql (e já presente no database.sql).
- Preço: R$ 36,90. Classificação: 14 (aparece para usuários com 14 anos ou mais).
- Tag: "Novo lançamento". Categorias: Ação, Aventura, RPG.
  Plataformas: PC e PlayStation 5. Lançado em 27/11/2026.
- Capa: public/uploads/capas/capa_ashes_of_time.jpg
  Ícone: public/uploads/icones/icone_ashes_of_time.jpg
SUGESTÕES A REVISAR (não vieram da criadora): preço, classificação 14, tamanho
(3,0 GB) e os requisitos mínimos e recomendados.

CATÁLOGO INICIAL: 20 JOGOS DE 5 CRIADORES FICTÍCIOS
-----------------------------------------------------
Cadastrado pela migração 25 do atualizar_banco.sql (e já presente no database.sql).
Todos os jogos são originais: títulos, descrições e criadores foram criados para
a loja. Não usamos jogos comerciais existentes, para não atribuir o trabalho de
outros estúdios a criadores que não existem.

Criadores (contas de demonstração, senha provisória Criador@2026, com primeiro acesso obrigatório):
- PixelFox: Sapo Voador, Neon Corrida 2099, Cofre de Pixels, Relógio de Areia
- Mirante Games: Jardim Suspenso, Cafeteria dos Gatos, Oficina de Trens Antigos, Pescaria na Maré Alta
- Kuro Studio: Sussurros da Casa 9, Ecos da Catacumba, Ronda dos Espíritos, Crônicas de Ferro e Névoa
- Rio Verde Jogos: Futebol de Rua do Bairro, Trilha das Montanhas Azuis, Raio de Maré, Clube da Estratégia Florestal
- Nebula Cabana: Pequena Nave, Grande Sonho, Constelação Perdida, Colônia Lunar 3, Ritmo do Crepúsculo

Ilustrações: as capas e os ícones são ilustrações geradas por programa, uma para
cada jogo, em public/uploads/capas e public/uploads/icones. Troque por artes reais
quando tiver (pelo painel do admin, em Editar jogo).

PENDENTE ANTES DE RECEBER DOAÇÕES:
- CPF (00000000011 a 00000000015), telefone e conta bancária ("PENDENTE") são
  marcadores, não dados reais. Troque pelos dados de cada criador.
- Os cinco criadores precisam trocar a senha provisória e cadastrar um e-mail real
  no primeiro acesso.
- Não há metas de doações nem doações para estes jogos: começam sem arrecadação.
- Preço, classificação, tamanho e requisitos são sugestões, para revisão.

CORREÇÃO: CEP E ESTADO NO CHECKOUT
----------------------------------
O campo "Estado (UF)" do endereço estava sem o atributo name, então a UF não era
enviada: a compra não completava e a busca de CEP falhava ao preencher o estado.
Agora o campo é enviado, a busca de CEP preenche rua, cidade e UF, e, se o ViaCEP
não responder, a UF pode ser escolhida à mão. A validação do servidor informa
exatamente quais campos faltam (por exemplo: "estado (UF)").

PIX: TIPO DE CHAVE E QR CODE
----------------------------
- O campo "Tipo de chave" agora usa o mesmo lilás dos demais campos do Pix.
- O QR Code enviado aparece no box do Pix (pagamento, doação e meta). A imagem está
  em public/assets/qrcode_pix.jpg.

ATENÇÃO antes de a loja ir ao ar:
- Ao ler a imagem, o QR Code aponta para https://github.com/Copy-Yan/Games-Haven,
  e não para um pagamento Pix. Quem escanear com o app do banco não vai pagar nada.
  Substitua por um QR Code Pix real, gerado para a chave da loja.
- A chave exibida (pix@gameshaven.com) é um valor de exemplo.
- Os pagamentos do site ainda são simulados: nenhuma cobrança real é feita.

DESTAQUE DA HOME: CAPA INTEIRA
------------------------------
A capa do jogo em destaque agora aparece inteira, sem cortes, na proporção original
(antes era recortada num retrato de 3:4 e as capas em paisagem perdiam as laterais).
Continuam no destaque: a etiqueta com a nota ("★ sem nota" quando o jogo ainda não tem),
o preço e o botão "Ver jogo". A descrição é cortada na última palavra inteira.

DESENVOLVEDORAS E PUBLICADORAS: VISÍVEIS SÓ PARA QUEM CADASTROU
--------------------------------------------------------------
Cada desenvolvedora e publicadora pertence a quem a cadastrou (coluna id_usuarios).
- Criador: a lista do formulário de adicionar jogo mostra só as suas desenvolvedoras e
  publicadoras. Um jogo não pode ser cadastrado com o cadastro de outro criador, mesmo
  que o id seja enviado à mão.
- Admin: vê e pode usar todas, inclusive as sem dono.
- Cadastros que já existiam: a desenvolvedora de cada criador pertence a ele (pelo nome
  igual ao apelido); a publicadora "Autopublicado" pertence ao admin; os demais (como
  "1234" e "Spy") ficaram sem dono e só o admin os vê. Para dar um deles a um criador,
  altere id_usuarios na tabela desenvolvedoras ou publicadoras.
- Quem não cadastrou uma publicadora precisa cadastrar a sua antes de criar um jogo.

Observação: o nome da desenvolvedora continua aparecendo na página pública do jogo.

RECUPERAÇÃO DE SENHA (MANUAL, PELO ADMIN)
-----------------------------------------
Sem envio automático de e-mail. O fluxo é:
1. O usuário clica em "Esqueceu a senha?" na tela de login, informa o e-mail e envia.
   O site registra um pedido pendente e mostra a mesma mensagem existindo ou não a conta.
2. O admin abre o painel > "Recuperação de senha". Vê o usuário, o apelido, o e-mail e a
   data de cadastro. A senha antiga não aparece: o site guarda só o hash, e ninguém consegue
   recuperá-la.
3. Ao clicar em "Atender (gerar senha)", o site cria uma senha provisória e a mostra uma vez,
   com um botão "Abrir no meu e-mail" que já prepara a mensagem. Envie-a pelo seu e-mail.
   Depois de sair da página, a senha não aparece de novo.
4. O usuário entra com a senha provisória e é obrigado a criar uma senha nova e cadastrar
   um e-mail (o primeiro acesso). A senha provisória deixa de valer depois disso.

Pedidos podem ser cancelados no mesmo painel. Não é possível atender um pedido duas vezes.

VERIFICAÇÃO DE ROBÔ: CLOUDFLARE TURNSTILE
-----------------------------------------
Usada na tela de entrada do site, no login e no cadastro.
1. No dashboard da Cloudflare: Turnstile > Add widget. Informe o domínio do site e o modo
   (Managed é o recomendado). Copie a chave do site (sitekey) e a chave secreta (secret).
2. Preencha 'sitekey' e 'secret' em config/turnstile.php. Sem as duas, a verificação fica
   desligada e o site funciona normalmente.
3. Para testar sem o widget real, use a chave de teste 1x00000000000000000000AA (sempre passa).

O widget coloca o token no formulário; o servidor confere com a chave secreta (includes/turnstile.php)
antes de testar a senha ou criar a conta. Tokens são de uso único e expiram.
Para desligar, use 'ativo' => false.

CORREÇÕES DESTA RODADA (testadas num MariaDB com o fluxo completo)
----------------------------------------------------------------------
- Erro "Unknown column nota_critica": a migração não tinha sido aplicada.
  Agora está no atualizar_banco.sql, que pode ser rodado sem erro.
- Tabelas com nomes em maiúsculo/minúsculo misturados: o código usa
  minúsculo, então o schema foi padronizado (funcionava só no Windows).
- Um usuário só conseguia um pedido na vida: a 2ª compra apagava a 1ª.
  Agora cada compra é um pedido novo, e o histórico fica completo.
- Doações repetidas do mesmo doador para o mesmo jogo eram somadas numa
  linha só. Agora cada doação é um registro, com sua nota fiscal.
- Cadastro de criador falhava (valores fora de ordem no INSERT).
- Telefone de celular (11 dígitos) era cortado para 10.
- Nota fiscal da venda somava o pedido inteiro. Agora soma só os jogos
  do criador que está vendo a nota.
- Remover jogo quebrava com erro do banco. Agora limpa os vínculos, e
  jogos com vendas ou doações não são removidos (aparece a mensagem).

BUGS CORRIGIDOS NESTA REVISÃO
----------------------------------
- jogos tinha UNIQUE(id_desenvolvedoras, id_publicadoras): travava o
  cadastro de um 2º jogo do mesmo estúdio+editora. Corrigido via
  atualizar_banco.sql (ver seção "ATUALIZAÇÃO" acima).
- Os campos "Capa" e "Nota Crítica" existiam nos formulários de
  Adicionar/Editar Jogo mas eram digitados e descartados (não havia
  coluna no banco nem código salvando). Agora são persistidos.
- O campo "Tags" do formulário de jogo também era descartado; agora
  vira categoria (tabela categorias/jogos_categorias), reaproveitando
  categorias já existentes pelo nome.

Todo o projeto é PHP puro - nenhuma linha de JavaScript em lugar
nenhum (já revisei o código-fonte procurando por <script>, onclick,
onchange etc. e não há nenhum).
