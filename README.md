<div align="center">

# 🍄 GamesHaven 🎮

**Plataforma web de venda de jogos digitais com foco em dar visibilidade a desenvolvedores independentes.**

[**Acessar o sistema online**](https://SEU-LINK-AQUI)

</div>

---

## Sumário

- [Sobre o projeto](#-sobre-o-projeto)
- [Funcionalidades](#-funcionalidades)
- [Perfis de usuário](#-perfis-de-usuário)
- [Tecnologias](#-tecnologias)
- [Arquitetura](#-arquitetura)
- [Estrutura de pastas](#-estrutura-de-pastas)
- [Instalação local (XAMPP)](#-instalação-local-xampp)
- [Configurações opcionais](#-configurações-opcionais)
- [Atualizando um banco existente](#-atualizando-um-banco-existente)
- [Segurança e limitações](#-segurança-e-limitações)
- [Equipe](#-equipe)

---

## 🍄 Sobre o projeto

O **GamesHaven** é uma loja de jogos digitais construída com **PHP** e **MySQL/MariaDB**, usando a arquitetura **MVC (Model-View-Controller)**, sem frameworks.

Tem dois objetivos: **vender jogos** e **ajudar criadores independentes a publicar seus trabalhos e ganhar visibilidade**. O criador pode publicar jogos, receber doações pelos seus títulos e abrir **metas de doações** para financiar novos projetos.

> Projeto acadêmico desenvolvido por **Anna Clara Benicio Rangel** e **João Victor Emiliano Delfino**, no curso de **Informática (RGI61)**, **3d Colégios**.

### 🎮 Acesso ao sistema

| | |
|---|---|
| **Endereço online** | https://gameshaven.page.gd/ |
| **Repositório** | https://github.com/Copy-Yan/Games-Haven |

---

## ✨ Funcionalidades

| Área | O que o sistema faz |
|------|---------------------|
| **Conta** | Cadastro e login, perfil com foto, troca de senha e primeiro acesso obrigatório para contas provisórias |
| **Senhas** | Regras obrigatórias (mínimo de 8 caracteres, maiúscula, minúscula e caractere especial) e medidor de força com [zxcvbn](https://github.com/dropbox/zxcvbn) |
| **Catálogo** | Home com destaque, novos lançamentos, jogos em destaque, mais jogados, recém cadastrados e recomendações; busca por nome; categorias |
| **Classificação etária** | Jogos classificados de L a 18 anos. Cada usuário vê apenas os jogos adequados à sua idade |
| **Página do jogo** | Descrição, preço, classificação, plataformas, requisitos e tamanho |
| **Carrinho e pagamento** | Carrinho com quantidades, checkout com endereço (busca de CEP) e pagamento via Pix ou cartão |
| **Desconto por doação** | Quem doa para um jogo ganha, na compra desse jogo, um desconto igual ao valor doado, limitado ao preço |
| **Biblioteca** | Jogos adquiridos ficam disponíveis na conta do usuário |
| **Doações** | Doações a jogos e a **metas de criadores** |
| **Notas fiscais** | Emitidas automaticamente a cada venda e doação, com visualização detalhada e impressão |
| **Criador** | Cadastro complementar, painel com publicação de jogos (capa e ícone), metas de doações, notas fiscais e cadastro privado de desenvolvedoras e publicadoras |
| **Suporte** | Chamados ao suporte com acompanhamento e respostas |
| **Administração** | Gestão de jogos, criadores, doações, compras, chamados, notas fiscais e pedidos de recuperação de senha |
| **Recuperação de senha** | O usuário pede pelo site e o administrador gera uma senha provisória, que o usuário troca no primeiro acesso |

---

## 👥 Perfis de usuário

O sistema tem três perfis, com permissões diferentes.

### 👤 Usuário
- Criar conta, fazer login e recuperar a senha;
- Pesquisar jogos, ver detalhes e comprar;
- Gerenciar a biblioteca e doar para jogos e metas;
- Abrir chamados no suporte.

### 🍄 Criador
- Completar o cadastro como criador independente;
- Publicar jogos com capa, ícone, descrição, preço e classificação;
- Criar metas de doações; cada meta atingida libera a publicação de um novo jogo;
- Acompanhar doações e notas fiscais dos seus jogos.

### 🛡️ Administrador
- Gerenciar todo o catálogo, criadores, doações, compras e chamados;
- Analisar notas fiscais e atender pedidos de recuperação de senha;
- Cadastrar desenvolvedoras e publicadoras.

---

## 🛠️ Tecnologias

| Camada | Tecnologia |
|--------|------------|
| Back-end | PHP 8.0+ com PDO (consultas preparadas) |
| Banco de dados | MySQL 8.0+ ou MariaDB (testado com MariaDB 10.11) |
| Front-end | HTML, CSS e JavaScript pontual (medidor de senha, busca de CEP e verificação) |
| Servidor | Apache ou o servidor embutido do XAMPP |
| Arquitetura | MVC, sem frameworks |

**Extensões PHP necessárias:** `pdo_mysql`. A extensão `curl` é necessária para as verificações externas opcionais (Cloudflare Turnstile e PAM360).

---

## 🏗️ Arquitetura

O sistema segue o padrão **MVC**:

| Camada | Pasta | Responsabilidade |
|--------|-------|------------------|
| **Controller** | `controllers/` | Recebe a requisição, valida e escolhe a tela |
| **Model** | `models/` | Regras de negócio e acesso ao banco |
| **View** | `views/` | Telas em HTML/PHP |

Todas as páginas passam pelo roteador `index.php`, que lê o parâmetro `page` e chama o controller correspondente. Exemplos:

```
index.php?page=home          → PrincipalController / home
index.php?page=jogo&id=3     → JogoController (página de um jogo)
index.php?page=pagamento     → PagamentoController
index.php?page=admin_notas   → NotaController (painel do admin)
```

Como as URLs usam `index.php?page=...`, **não é preciso configurar `mod_rewrite`**.

---

## 📁 Estrutura de pastas

```
gameshaven/
├── index.php                  # Roteador principal (todas as páginas passam por aqui)
├── database.sql               # Banco completo para instalação do zero
├── atualizar_banco.sql        # Atualização de um banco já existente (pode rodar mais de uma vez)
├── README.txt                 # Notas de instalação e de cada alteração
├── config/
│   ├── database.php           # Conexão com o banco (host, nome, usuário e senha)
│   ├── doacoes.php            # Regra do desconto por doação
│   ├── loja.php               # Dados do emitente nas notas fiscais
│   ├── pam.php                # Validação de senha pelo ManageEngine PAM360 (opcional)
│   └── turnstile.php          # Verificação de robô com Cloudflare Turnstile (opcional)
├── controllers/               # Um controller por área (Auth, Jogo, Pagamento, Criador, Admin...)
├── models/                    # Usuario, Jogo, Pedido, Doacao, MetaDoacao, NotaFiscal...
├── views/
│   ├── admin/                 # Painel do administrador
│   ├── auth/                  # Login, cadastro, primeiro acesso, recuperação de senha
│   ├── criador/               # Painel do criador
│   ├── jogos/, carrinho/, pagamento/, biblioteca/, nota/...
│   └── partials/              # Trechos reutilizados (formulário de endereço...)
├── includes/                  # Funções auxiliares (validação de senha, idade, PAM, Turnstile...)
└── public/
    ├── css/                   # Estilos separados por página
    ├── js/                    # Scripts pontuais (busca de CEP, medidor de senha)
    ├── assets/                # Logo e imagens do sistema
    └── uploads/               # Capas, ícones e fotos enviadas pelos usuários
```

---

## 🚀 Instalação local (XAMPP)

### Pré-requisitos

- [XAMPP](https://www.apachefriends.org/) (ou WAMP/Laragon) com **PHP 8.0+**, **MySQL/MariaDB**, **Apache** e a extensão `pdo_mysql` ativa (e `curl`, se usar as verificações externas);
- Navegador web.

### Passo a passo

1. **Copie a pasta** `gameshaven` para `C:\xampp\htdocs\`. O caminho final deve ser `C:\xampp\htdocs\gameshaven\index.php`.
2. **Inicie** o Apache e o MySQL pelo painel do XAMPP.
3. **Crie o banco e importe o script:** abra `http://localhost/phpmyadmin`, clique em **Novo**, e importe o arquivo `database.sql` (ele cria o banco `gameshaven` com todas as tabelas e o catálogo de demonstração).
4. **Confira a conexão** em `config/database.php`. Com a configuração padrão do XAMPP (`root` e senha vazia), não é preciso alterar nada.
5. **Acesse o sistema:** `http://localhost/gameshaven/index.php?page=home`.

### Primeiro acesso

O script cria uma **conta de administrador provisória**. Ao entrar pela primeira vez, o sistema pede uma nova senha e um e-mail real, antes de liberar qualquer página. As credenciais provisórias estão documentadas no `README.txt` do projeto. Elas **não devem ser publicadas no GitHub** e precisam ser trocadas no primeiro acesso.

---

## ⚙️ Configurações opcionais

Todas as configurações ficam na pasta `config/`. Nenhuma é obrigatória para testar o sistema.

| Arquivo | Para que serve | Como ativar |
|---------|----------------|-------------|
| `turnstile.php` | Verificação de robô (Cloudflare Turnstile) no cadastro, no login e na entrada | Crie um widget no painel da Cloudflare e preencha `sitekey` e `secret`. Sem as chaves, fica desligado |
| `pam.php` | Validação das senhas pela política de segurança do ManageEngine PAM360 | Preencha host, porta, token e nome da política, e mude `ativo` para `true` |
| `doacoes.php` | Limite do desconto por doação | Ajuste `desconto_maximo_percentual` |
| `loja.php` | Razão social, CNPJ e endereço que aparecem nas notas fiscais | Preencha com os dados reais da loja |

> A chave do Turnstile para testes locais é `1x00000000000000000000AA` (sempre aprovada). Para proteção real, use as chaves do seu widget.

---

## 🔄 Atualizando um banco existente

- **Instalação nova:** importe apenas o `database.sql`.
- **Banco que já existe, com dados:** importe apenas o `atualizar_banco.sql`. Ele só cria o que falta e pode ser executado mais de uma vez sem duplicar nada.

Não junte os dois arquivos: o `database.sql` já contém a atualização, e o `atualizar_banco.sql` falha ao ser rodado sobre um banco com dados se estiver concatenado a ele.

---

## 🔒 Segurança e limitações

**Boas práticas**

- Senhas guardadas apenas como hash (`password_hash`), nunca em texto puro;
- Consultas ao banco com **PDO e consultas preparadas**, contra injeção de SQL;
- Chaves de API (Cloudflare, PAM) ficam só no servidor, em arquivos de configuração;
- Os links de recuperação de senha e os tokens são de uso único e expiram.

**Limitações do projeto acadêmico**

- Os **pagamentos são simulados**: nenhuma cobrança real é feita;
- A chave Pix exibida é um **valor de exemplo**;
- As **notas fiscais são documentos auxiliares**, sem validade fiscal;
- O catálogo inicial traz **jogos e criadores fictícios**, criados só para demonstração;
- Antes de usar em produção, troque as credenciais padrão, configure HTTPS e revise as configurações de `config/`.

---

## 👩‍💻 Equipe

| Nome | Função |
|------|--------|
| **Anna Clara Benicio Rangel** | Desenvolvimento |
| **João Victor Emiliano Delfino** | Desenvolvimento |

---

<div align="center">

🍄 **GamesHaven** — KEEP PLAYING. 🎮

</div>
