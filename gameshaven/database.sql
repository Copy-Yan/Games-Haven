CREATE TABLE usuarios (
    id_usuarios int PRIMARY KEY AUTO_INCREMENT,
    nome_usuario varchar (100) UNIQUE NOT NULL,
    nickname varchar (100) UNIQUE NOT NULL,
    email varchar (100) UNIQUE NOT NULL,
    senha varchar (250) NOT NULL,
    data_nascimento DATE NOT NULL,
    status ENUM ('ativo', 'inativo', 'banido') NOT NULL DEFAULT 'ativo',
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP 
   
) ENGINE=InnoDB;

CREATE TABLE enderecos (
    id_enderecos INT PRIMARY KEY AUTO_INCREMENT,
    id_usuarios INT NOT NULL,
    rua VARCHAR(100) NOT NULL,
    numero INT NOT NULL,
    cidade varchar (50) NOT NULL,
    cep char (8) NOT NULL,
    estado char (2) NOT NULL,
    complemento varchar (55) NULL,
   
   UNIQUE (id_usuarios),
    
    FOREIGN KEY (id_usuarios) REFERENCES usuarios (id_usuarios)
) ENGINE=InnoDB;

CREATE TABLE desenvolvedoras (
     id_desenvolvedoras INT PRIMARY KEY AUTO_INCREMENT,
     nome varchar (50) NOT NULL,
     data_fundacao date NOT NULL,
     pais VARCHAR (45) NOT NULL

) ENGINE=InnoDB;

CREATE TABLE publicadoras (
     id_publicadoras INT PRIMARY KEY AUTO_INCREMENT,
     nome varchar (100) NOT NULL,
     pais VARCHAR (45) NOT NULL

) ENGINE=InnoDB;

CREATE TABLE jogos (
    id_jogos INT PRIMARY KEY AUTO_INCREMENT,
    id_desenvolvedoras INT NOT NULL,
    id_publicadoras INT NOT NULL,	
    titulo varchar (100) NOT NULL,
    descricao varchar (250) NOT NULL	,
    preco DECIMAL(10, 2) NOT NULL,
    data_lancamento DATE NOT NULL,
    classificacao_etaria VARCHAR(3) NOT NULL,
    tamanho_download DECIMAL(10, 2) NOT NULL,
    requisitos_minimos VARCHAR(250) NOT NULL,
    requisitos_recomendados VARCHAR (250) NOT NULL,

    UNIQUE (id_desenvolvedoras, id_publicadoras),
    
    FOREIGN KEY (id_desenvolvedoras) REFERENCES desenvolvedoras (id_desenvolvedoras),  
    FOREIGN KEY (id_publicadoras) REFERENCES publicadoras (id_publicadoras)

) ENGINE=InnoDB;

CREATE TABLE categorias (
     id_categorias INT PRIMARY KEY AUTO_INCREMENT,
     nome VARCHAR(100) NOT NULL

) ENGINE=InnoDB;

CREATE TABLE jogos_categorias (
    id_jogosCategorias INT PRIMARY KEY AUTO_INCREMENT,
    id_jogos INT NOT NULL,
    id_categorias INT NOT NULL,

    UNIQUE (id_jogos, id_categorias), 
    
    FOREIGN KEY (id_jogos) REFERENCES jogos (id_jogos),
    FOREIGN KEY (id_categorias) REFERENCES categorias (id_categorias)

) ENGINE=InnoDB;

CREATE TABLE biblioteca (
    id_biblioteca int PRIMARY KEY AUTO_INCREMENT,
    id_usuarios INT NOT NULL,
    id_jogos INT NOT NULL,
    data_compra date NOT null,

    UNIQUE (id_usuarios, id_jogos),
    
    FOREIGN KEY (id_usuarios) REFERENCES usuarios (id_usuarios),
    FOREIGN KEY (id_jogos) REFERENCES jogos (id_jogos)

) ENGINE=InnoDB;

CREATE TABLE carrinho (
    id_carrinho INT PRIMARY KEY AUTO_INCREMENT,
    id_usuarios INT NOT NULL,
   created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

   UNIQUE (id_usuarios),
    
    FOREIGN KEY (id_usuarios) REFERENCES usuarios (id_usuarios)

) ENGINE=InnoDB;

CREATE TABLE carrinho_itens (
    id_carrinhoItens INT PRIMARY KEY AUTO_INCREMENT,
    id_carrinho INT NOT NULL,
    id_jogos INT NOT NULL,
    quantidade INT NOT NULL,

   UNIQUE (id_carrinho, id_jogos),
 
    FOREIGN KEY (id_carrinho) REFERENCES carrinho (id_carrinho),
    FOREIGN KEY (id_jogos) REFERENCES jogos (id_jogos)

) ENGINE=InnoDB;
    
CREATE TABLE pedidos (
    id_pedidos INT PRIMARY KEY AUTO_INCREMENT,
    id_usuarios INT NOT NULL,
    data_pedido DATE NOT NULL,
    valor_total decimal (10,2) NOT NULL,
    status ENUM('pendente','pago','cancelado') DEFAULT 'pendente',

    UNIQUE (id_usuarios),
    
    FOREIGN KEY (id_usuarios) REFERENCES usuarios (id_usuarios)

) ENGINE=InnoDB;

CREATE TABLE pedido_itens (
    id_pedidoItens INT PRIMARY KEY AUTO_INCREMENT,
    id_pedidos INT NOT NULL,
    id_jogos INT NOT NULL,
    preco_unitario DECIMAL(10, 2) NOT NULL,

    UNIQUE (id_pedidos, id_jogos),
    
    FOREIGN KEY (id_pedidos) REFERENCES pedidos (id_pedidos),
    FOREIGN KEY (id_jogos) REFERENCES jogos (id_jogos)

) ENGINE=InnoDB;


CREATE TABLE pagamentos (
    id_pagamentos INT PRIMARY KEY AUTO_INCREMENT,
    id_pedidos INT NOT NULL,
    data_pagamento DATE NOT NULL,
    metodo ENUM('cartao credito', 'pix', 'cartao debito') NOT NULL,
    status ENUM('pendente', 'aprovado', 'recusado') DEFAULT 'pendente',
    
    UNIQUE (id_pedidos),
    
    FOREIGN KEY (id_pedidos) REFERENCES pedidos (id_pedidos)

) ENGINE=InnoDB;

 CREATE TABLE avaliacoes (
    id_avaliacoes INT PRIMARY KEY AUTO_INCREMENT,
    id_usuarios INT NOT NULL,
    id_jogos INT NOT NULL,
    nota INT(4) NOT NULL,
    comentario VARCHAR(100) NOT NULL,
    data_avaliacao DATE NOT NULL,

    UNIQUE (id_usuarios, id_jogos),
    CHECK (nota >= 0 AND nota <= 5),

    FOREIGN KEY (id_usuarios) REFERENCES usuarios (id_usuarios),
    FOREIGN KEY (id_jogos) REFERENCES jogos(id_jogos)
) ENGINE=InnoDB;

CREATE TABLE plataformas (
    id_plataformas INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(150) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE jogos_plataformas (
    id_jogosPlataformas INT PRIMARY KEY AUTO_INCREMENT,
    id_jogos INT NOT NULL,
    id_plataformas INT NOT NULL,
    
    UNIQUE (id_jogos, id_plataformas),

    FOREIGN KEY (id_jogos) REFERENCES jogos (id_jogos),
    FOREIGN KEY (id_plataformas) REFERENCES plataformas (id_plataformas) 
) ENGINE=InnoDB;

CREATE TABLE suporte (
    id_suporte INT PRIMARY KEY AUTO_INCREMENT,
    id_usuarios INT NOT NULL,
    assunto VARCHAR (150) NOT NULL,
    descricao TEXT NOT NULL, 
    categoria ENUM('Pagamento', 'Conta', 'Produto') NOT NULL,
    status ENUM ('Aberto', 'Pendente', 'Resolvido', 'Fechado') NOT NULL DEFAULT 'pendente', 
    data_abertura DATETIME DEFAULT CURRENT_TIMESTAMP,
    data_fechamento DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    UNIQUE (id_usuarios),
    
    FOREIGN KEY (id_usuarios) REFERENCES usuarios (id_usuarios)
    
) ENGINE=INNODB;

CREATE TABLE suporte_mensagens (
    id_mensagens INT PRIMARY KEY AUTO_INCREMENT,
    id_suporte INT NOT NULL,
    id_usuarios INT NOT NULL,
    mensagem TEXT NOT NULL,
    data_envio DATETIME DEFAULT CURRENT_TIMESTAMP,

    UNIQUE (id_suporte, id_usuarios),
    
    FOREIGN KEY (id_suporte) REFERENCES suporte (id_suporte),
    FOREIGN KEY (id_usuarios) REFERENCES usuarios (id_usuarios)
    
) ENGINE=INNODB;

CREATE TABLE doacoes (
    id_doacoes INT PRIMARY KEY AUTO_INCREMENT,
    id_criadores INT NOT NULL,
    id_usuarios INT NOT NULL,
    id_jogos INT NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    data_doacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    metodo ENUM('cartao credito', 'pix', 'cartao debito') NOT NULL,
    status ENUM('pendente', 'aprovado', 'recusado') DEFAULT 'pendente',

    UNIQUE(id_criadores, id_usuarios, id_jogos),

    FOREIGN KEY (id_usuarios) REFERENCES usuarios (id_usuarios),
    FOREIGN KEY (id_jogos) REFERENCES jogos (id_jogos)
) ENGINE=InnoDB;

CREATE TABLE criadores (
    id_criadores INT PRIMARY KEY AUTO_INCREMENT,
    id_usuarios INT NOT NULL,
    id_doacoes INT NOT NULL,
    CPF CHAR(11) NOT NULL UNIQUE,
    conta_bancaria VARCHAR(50) NOT NULL,
    telefone CHAR(10) NOT NULL UNIQUE,
    nota_fiscal_padrao VARCHAR(200) NULL,
    data_cadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE(id_usuarios, id_doacoes),

    FOREIGN KEY (id_usuarios) REFERENCES usuarios (id_usuarios)
) ENGINE=InnoDB; 

CREATE TABLE nota_fiscal (
    id_fiscal INT PRIMARY KEY AUTO_INCREMENT,
    id_pedidos INT NOT NULL,
    id_doacoes INT NOT NULL,
    numero_nota VARCHAR(20) NOT NULL UNIQUE,
    serie VARCHAR(5) NOT NULL DEFAULT '1',
    chave_acesso VARCHAR(44) NULL UNIQUE,
    data_emissao DATETIME DEFAULT CURRENT_TIMESTAMP,
    valor_produtos DECIMAL(10,2) NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    status ENUM('autorizada', 'cancelada', 'pendente') NOT NULL DEFAULT 'pendente',
    motivo_cancelamento VARCHAR(200) NULL,

    UNIQUE (id_pedidos, id_doacoes),

    FOREIGN KEY (id_pedidos) REFERENCES pedidos (id_pedidos),
    FOREIGN KEY (id_doacoes) REFERENCES doacoes (id_doacoes)
) ENGINE=InnoDB;  

CREATE TABLE jogos_criadores (
    id_jogosCriadores INT PRIMARY KEY AUTO_INCREMENT,
    id_jogos INT NOT NULL,
    id_criadores INT NOT NULL,

    UNIQUE (id_jogos, id_criadores),

    FOREIGN KEY (id_jogos) REFERENCES jogos (id_jogos),
    FOREIGN KEY (id_criadores) REFERENCES criadores (id_criadores)
) ENGINE=InnoDB;

ALTER TABLE criadores
ADD CONSTRAINT id_doacoes
FOREIGN KEY (id_doacoes) REFERENCES doacoes (id_doacoes)
ON DELETE CASCADE ON UPDATE CASCADE;

ALTER TABLE doacoes
ADD CONSTRAINT id_criadores
FOREIGN KEY (id_criadores) REFERENCES criadores (id_criadores)
ON DELETE CASCADE ON UPDATE CASCADE;


SET NAMES utf8mb4;
SET NAMES utf8mb4;
SET NAMES utf8mb4;
SET NAMES utf8mb4;
SET NAMES utf8mb4;
SET NAMES utf8mb4;
SET NAMES utf8mb4;
SET NAMES utf8mb4;
SET NAMES utf8mb4;
SET NAMES utf8mb4;
SET NAMES utf8mb4;
SET NAMES utf8mb4;
SET NAMES utf8mb4;
SET NAMES utf8mb4;
SET NAMES utf8mb4;
-- ============================================================
-- EXTENSÕES DO GAMESHAVEN (adicionadas para o sistema funcionar)
-- Todos os passos abaixo são IDEMPOTENTES: conferem antes de alterar,
-- então podem ser executados mais de uma vez sem dar erro.
-- A tabela original que você mandou não trazia: um jeito de marcar
-- administradores, colunas de capa/nota crítica no jogo, nem ligação
-- entre notas fiscais e pedidos/doações sem exigir os dois ao mesmo tempo.
-- ============================================================

-- 1) Administradores: coluna is_admin em usuarios
SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'usuarios' AND COLUMN_NAME = 'is_admin') = 0,
             'ALTER TABLE usuarios ADD COLUMN is_admin TINYINT(1) NOT NULL DEFAULT 0',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

-- 2) criadores e doações têm referência circular (criadores -> doacoes -> criadores).
--    Para conseguir cadastrar o primeiro criador, id_doacoes em criadores vira opcional.
ALTER TABLE criadores MODIFY id_doacoes INT NULL;

-- 3) Respostas do suporte (o admin responde o ticket)
CREATE TABLE IF NOT EXISTS suporte_respostas (
    id_resposta INT PRIMARY KEY AUTO_INCREMENT,
    id_suporte INT NOT NULL,
    id_usuarios INT NOT NULL,
    resposta TEXT NOT NULL,
    data_resposta DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_suporte) REFERENCES suporte (id_suporte),
    FOREIGN KEY (id_usuarios) REFERENCES usuarios (id_usuarios)
) ENGINE=InnoDB;

-- 4) Capa e nota crítica do jogo (os formulários já tinham esses campos)
SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'jogos' AND COLUMN_NAME = 'capa') = 0,
             'ALTER TABLE jogos ADD COLUMN capa VARCHAR(255) NULL AFTER titulo',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'jogos' AND COLUMN_NAME = 'nota_critica') = 0,
             'ALTER TABLE jogos ADD COLUMN nota_critica DECIMAL(3,1) NULL',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

-- 5) Jogos: a UNIQUE (id_desenvolvedoras, id_publicadoras) impedia um 2º jogo
--    do mesmo estúdio+editora. Antes de remover essa UNIQUE, criamos índices
--    simples para as duas chaves estrangeiras (o MySQL recusa o DROP se a FK
--    depender dela).
SET @s := IF((SELECT COUNT(*) FROM information_schema.STATISTICS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'jogos' AND INDEX_NAME = 'idx_jogos_desenvolvedoras') = 0,
             'ALTER TABLE jogos ADD INDEX idx_jogos_desenvolvedoras (id_desenvolvedoras)',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @s := IF((SELECT COUNT(*) FROM information_schema.STATISTICS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'jogos' AND INDEX_NAME = 'idx_jogos_publicadoras') = 0,
             'ALTER TABLE jogos ADD INDEX idx_jogos_publicadoras (id_publicadoras)',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

-- Acha o índice UNIQUE composto (2 colunas, começando por id_desenvolvedoras) e o remove.
SET @comp := (
    SELECT s.INDEX_NAME FROM information_schema.STATISTICS s
    WHERE s.TABLE_SCHEMA = DATABASE() AND s.TABLE_NAME = 'jogos'
      AND s.NON_UNIQUE = 0 AND s.INDEX_NAME <> 'PRIMARY'
      AND s.COLUMN_NAME = 'id_desenvolvedoras' AND s.SEQ_IN_INDEX = 1
      AND (SELECT COUNT(*) FROM information_schema.STATISTICS t
           WHERE t.TABLE_SCHEMA = s.TABLE_SCHEMA AND t.TABLE_NAME = s.TABLE_NAME
             AND t.INDEX_NAME = s.INDEX_NAME) = 2
    LIMIT 1
);
SET @s := IF(@comp IS NULL, 'DO 0', CONCAT('ALTER TABLE jogos DROP INDEX `', @comp, '`'));
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

-- 6) Nota fiscal: uma nota pode ser de uma COMPRA ou de uma DOAÇÃO (não as duas
--    obrigatórias ao mesmo tempo). Uma CHECK garante que pelo menos uma exista.
ALTER TABLE nota_fiscal MODIFY id_pedidos INT NULL;
ALTER TABLE nota_fiscal MODIFY id_doacoes INT NULL;

SET @s := IF((SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS
              WHERE CONSTRAINT_SCHEMA = DATABASE() AND TABLE_NAME = 'nota_fiscal'
                AND CONSTRAINT_NAME = 'chk_nota_fiscal_origem') = 0,
             'ALTER TABLE nota_fiscal ADD CONSTRAINT chk_nota_fiscal_origem CHECK (id_pedidos IS NOT NULL OR id_doacoes IS NOT NULL)',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

-- 7) Pedidos: cada compra vira um pedido novo. A UNIQUE(id_usuarios) do schema
--    original impedia um 2º pedido do mesmo usuário (a compra seguinte apagava a anterior).
SET @s := IF((SELECT COUNT(*) FROM information_schema.STATISTICS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pedidos' AND INDEX_NAME = 'idx_pedidos_usuarios') = 0,
             'ALTER TABLE pedidos ADD INDEX idx_pedidos_usuarios (id_usuarios)',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @comp := (
    SELECT s.INDEX_NAME FROM information_schema.STATISTICS s
    WHERE s.TABLE_SCHEMA = DATABASE() AND s.TABLE_NAME = 'pedidos'
      AND s.NON_UNIQUE = 0 AND s.INDEX_NAME <> 'PRIMARY'
      AND s.COLUMN_NAME = 'id_usuarios' AND s.SEQ_IN_INDEX = 1
      AND (SELECT COUNT(*) FROM information_schema.STATISTICS t
           WHERE t.TABLE_SCHEMA = s.TABLE_SCHEMA AND t.TABLE_NAME = s.TABLE_NAME
             AND t.INDEX_NAME = s.INDEX_NAME) = 1
    LIMIT 1
);
SET @s := IF(@comp IS NULL, 'DO 0', CONCAT('ALTER TABLE pedidos DROP INDEX `', @comp, '`'));
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

-- 8) Doações: cada doação é um registro próprio (nota fiscal por doação e histórico
--    completo). A UNIQUE(id_criadores, id_usuarios, id_jogos) somava doações repetidas.
SET @s := IF((SELECT COUNT(*) FROM information_schema.STATISTICS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doacoes' AND INDEX_NAME = 'idx_doacoes_criadores') = 0,
             'ALTER TABLE doacoes ADD INDEX idx_doacoes_criadores (id_criadores)',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @s := IF((SELECT COUNT(*) FROM information_schema.STATISTICS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doacoes' AND INDEX_NAME = 'idx_doacoes_usuarios') = 0,
             'ALTER TABLE doacoes ADD INDEX idx_doacoes_usuarios (id_usuarios)',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @s := IF((SELECT COUNT(*) FROM information_schema.STATISTICS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doacoes' AND INDEX_NAME = 'idx_doacoes_jogos') = 0,
             'ALTER TABLE doacoes ADD INDEX idx_doacoes_jogos (id_jogos)',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @comp := (
    SELECT s.INDEX_NAME FROM information_schema.STATISTICS s
    WHERE s.TABLE_SCHEMA = DATABASE() AND s.TABLE_NAME = 'doacoes'
      AND s.NON_UNIQUE = 0 AND s.INDEX_NAME <> 'PRIMARY'
      AND s.COLUMN_NAME = 'id_criadores' AND s.SEQ_IN_INDEX = 1
      AND (SELECT COUNT(*) FROM information_schema.STATISTICS t
           WHERE t.TABLE_SCHEMA = s.TABLE_SCHEMA AND t.TABLE_NAME = s.TABLE_NAME
             AND t.INDEX_NAME = s.INDEX_NAME) = 3
    LIMIT 1
);
SET @s := IF(@comp IS NULL, 'DO 0', CONCAT('ALTER TABLE doacoes DROP INDEX `', @comp, '`'));
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

-- 9) Criadores: telefone celular tem 11 dígitos (era CHAR(10), o código cortava o número)
--    e conta_bancaria precisa caber agência + chave Pix.
ALTER TABLE criadores MODIFY telefone VARCHAR(20) NOT NULL;
ALTER TABLE criadores MODIFY conta_bancaria VARCHAR(150) NOT NULL;

-- 10) Nota fiscal guarda o criador: a nota de uma venda mostra só o valor dos jogos
--     daquele criador (e não o total do pedido, que pode ter jogos de vários criadores).
SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'nota_fiscal' AND COLUMN_NAME = 'id_criadores') = 0,
             'ALTER TABLE nota_fiscal ADD COLUMN id_criadores INT NULL AFTER id_doacoes',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

-- 11) Tag do jogo (mesma lista do GameStormy: Jogo, Oferta da semana, Destaque...)
SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'jogos' AND COLUMN_NAME = 'tag') = 0,
             "ALTER TABLE jogos ADD COLUMN tag VARCHAR(50) NOT NULL DEFAULT 'Jogo'",
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

-- 12) Valores iniciais de plataformas e categorias (só insere o que ainda não existe)
INSERT INTO plataformas (nome) SELECT 'PC' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM plataformas WHERE nome = 'PC');
INSERT INTO plataformas (nome) SELECT 'PlayStation 5' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM plataformas WHERE nome = 'PlayStation 5');
INSERT INTO plataformas (nome) SELECT 'Xbox Series X|S' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM plataformas WHERE nome = 'Xbox Series X|S');
INSERT INTO plataformas (nome) SELECT 'Nintendo Switch' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM plataformas WHERE nome = 'Nintendo Switch');
INSERT INTO plataformas (nome) SELECT 'Mobile' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM plataformas WHERE nome = 'Mobile');

INSERT INTO categorias (nome) SELECT 'Ação' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM categorias WHERE nome = 'Ação');
INSERT INTO categorias (nome) SELECT 'Aventura' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM categorias WHERE nome = 'Aventura');
INSERT INTO categorias (nome) SELECT 'RPG' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM categorias WHERE nome = 'RPG');
INSERT INTO categorias (nome) SELECT 'Indie' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM categorias WHERE nome = 'Indie');
INSERT INTO categorias (nome) SELECT 'Simulação' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM categorias WHERE nome = 'Simulação');
INSERT INTO categorias (nome) SELECT 'Estratégia' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM categorias WHERE nome = 'Estratégia');
INSERT INTO categorias (nome) SELECT 'Terror' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM categorias WHERE nome = 'Terror');
INSERT INTO categorias (nome) SELECT 'Cozy' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM categorias WHERE nome = 'Cozy');
INSERT INTO categorias (nome) SELECT 'Esportes' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM categorias WHERE nome = 'Esportes');
INSERT INTO categorias (nome) SELECT 'Corrida' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM categorias WHERE nome = 'Corrida');

-- 13) Foto de perfil do usuário (caminho do arquivo em public/uploads/avatares/)
SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'usuarios' AND COLUMN_NAME = 'foto_perfil') = 0,
             'ALTER TABLE usuarios ADD COLUMN foto_perfil VARCHAR(255) NULL',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

-- 14) Ícone pequeno do jogo (miniatura usada nas listas; diferente da capa)
SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'jogos' AND COLUMN_NAME = 'icone') = 0,
             'ALTER TABLE jogos ADD COLUMN icone VARCHAR(255) NULL AFTER capa',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

-- 15) Data de cadastro do jogo (para mostrar os recém-cadastrados na Home)
SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'jogos' AND COLUMN_NAME = 'cadastrado_em') = 0,
             'ALTER TABLE jogos ADD COLUMN cadastrado_em TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

-- 16) Notas fiscais detalhadas: quantidade nos itens do pedido e retrato dos dados na emissão
SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pedido_itens' AND COLUMN_NAME = 'quantidade') = 0,
             'ALTER TABLE pedido_itens ADD COLUMN quantidade INT NOT NULL DEFAULT 1',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'nota_fiscal' AND COLUMN_NAME = 'comprador_nome') = 0,
             'ALTER TABLE nota_fiscal ADD COLUMN comprador_nome VARCHAR(100) NULL',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'nota_fiscal' AND COLUMN_NAME = 'comprador_email') = 0,
             'ALTER TABLE nota_fiscal ADD COLUMN comprador_email VARCHAR(100) NULL',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'nota_fiscal' AND COLUMN_NAME = 'forma_pagamento') = 0,
             'ALTER TABLE nota_fiscal ADD COLUMN forma_pagamento VARCHAR(30) NULL',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'nota_fiscal' AND COLUMN_NAME = 'status_pagamento') = 0,
             'ALTER TABLE nota_fiscal ADD COLUMN status_pagamento VARCHAR(20) NULL',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'nota_fiscal' AND COLUMN_NAME = 'end_rua') = 0,
             'ALTER TABLE nota_fiscal ADD COLUMN end_rua VARCHAR(100) NULL',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'nota_fiscal' AND COLUMN_NAME = 'end_numero') = 0,
             'ALTER TABLE nota_fiscal ADD COLUMN end_numero INT NULL',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'nota_fiscal' AND COLUMN_NAME = 'end_complemento') = 0,
             'ALTER TABLE nota_fiscal ADD COLUMN end_complemento VARCHAR(55) NULL',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'nota_fiscal' AND COLUMN_NAME = 'end_cidade') = 0,
             'ALTER TABLE nota_fiscal ADD COLUMN end_cidade VARCHAR(50) NULL',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'nota_fiscal' AND COLUMN_NAME = 'end_estado') = 0,
             'ALTER TABLE nota_fiscal ADD COLUMN end_estado CHAR(2) NULL',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'nota_fiscal' AND COLUMN_NAME = 'end_cep') = 0,
             'ALTER TABLE nota_fiscal ADD COLUMN end_cep CHAR(8) NULL',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

-- 17) Metas de doações (criador libera a criação de jogos) e desconto por doação
CREATE TABLE IF NOT EXISTS metas_doacao (
    id_metas INT PRIMARY KEY AUTO_INCREMENT,
    id_criadores INT NOT NULL,
    titulo VARCHAR(100) NOT NULL,
    descricao VARCHAR(250) NULL,
    valor_meta DECIMAL(10,2) NOT NULL,
    status ENUM('aberta','atingida','usada') NOT NULL DEFAULT 'aberta',
    id_jogos INT NULL,
    data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    data_atingida DATETIME NULL,
    FOREIGN KEY (id_criadores) REFERENCES criadores (id_criadores),
    FOREIGN KEY (id_jogos) REFERENCES jogos (id_jogos) ON DELETE SET NULL
) ENGINE=InnoDB;

-- Doações podem ser para um jogo (id_jogos) ou para uma meta (id_metas)
ALTER TABLE doacoes MODIFY id_jogos INT NULL;
SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'doacoes' AND COLUMN_NAME = 'id_metas') = 0,
             'ALTER TABLE doacoes ADD COLUMN id_metas INT NULL',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;
SET @s := IF((SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS
              WHERE CONSTRAINT_SCHEMA = DATABASE() AND TABLE_NAME = 'doacoes' AND CONSTRAINT_NAME = 'fk_doacoes_metas') = 0,
             'ALTER TABLE doacoes ADD CONSTRAINT fk_doacoes_metas FOREIGN KEY (id_metas) REFERENCES metas_doacao (id_metas)',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

-- Desconto aplicado a cada item do pedido (valor da doação do usuário para aquele jogo)
SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'pedido_itens' AND COLUMN_NAME = 'desconto') = 0,
             'ALTER TABLE pedido_itens ADD COLUMN desconto DECIMAL(10,2) NOT NULL DEFAULT 0',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

-- 18) Admin provisório: a conta 'admin' precisa trocar a senha e cadastrar um e-mail no primeiro acesso
SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'usuarios' AND COLUMN_NAME = 'precisa_configurar') = 0,
             'ALTER TABLE usuarios ADD COLUMN precisa_configurar TINYINT(1) NOT NULL DEFAULT 0',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;

-- Só cria se ainda não existir um usuário 'admin' (não sobrescreve uma conta existente)
INSERT INTO usuarios (nome_usuario, nickname, email, senha, data_nascimento, status, is_admin, precisa_configurar)
SELECT 'admin', 'admin_provisorio', 'admin@pendente.invalido', '$2y$10$PWdYWMi2Z4Y0qm4t9w6gPO9XIiX3ZUVFCIT6v6nWoL0qZomAbMYHe', '1990-01-01', 'ativo', 1, 1
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE nome_usuario = 'admin' OR nickname = 'admin_provisorio' OR email = 'admin@pendente.invalido');

-- 20) Primeiros jogos da loja: O Familiar da Bruxa (criadora Benicio)
ALTER TABLE jogos MODIFY descricao TEXT NOT NULL;

INSERT INTO desenvolvedoras (nome, data_fundacao, pais)
SELECT 'Benicio', '2026-01-01', 'BR' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM desenvolvedoras WHERE nome = 'Benicio');

INSERT INTO publicadoras (nome, pais)
SELECT 'Autopublicado', 'BR' FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM publicadoras WHERE nome = 'Autopublicado');

-- Conta da criadora. Senha provisória: ela deve trocá-la e cadastrar um e-mail no primeiro acesso.
-- CPF, telefone e conta bancária são PLACEHOLDERS: troque pelos dados reais antes de receber doações.
INSERT INTO usuarios (nome_usuario, nickname, email, senha, data_nascimento, status, is_admin, precisa_configurar)
SELECT 'benicio', 'Benicio', 'benicio@pendente.invalido', '$2y$10$pljJ8TC5tAyIf6c3HcpT1.FPmsrPalhk4zPosqQ9GEH6/SvHKRoSO', '1990-01-01', 'ativo', 0, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE nome_usuario = 'benicio' OR nickname = 'Benicio' OR email = 'benicio@pendente.invalido');

INSERT INTO criadores (id_usuarios, CPF, conta_bancaria, telefone)
SELECT u.id_usuarios, '00000000000', 'PENDENTE', '0000000000'
FROM usuarios u
WHERE u.nome_usuario = 'benicio'
  AND NOT EXISTS (SELECT 1 FROM criadores c WHERE c.id_usuarios = u.id_usuarios);

INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'O Familiar da Bruxa', 'O Familiar da Bruxa

Em uma pequena cabana escondida no meio de uma floresta encantada, você é o fiel companheiro de uma bruxa que está sempre envolvida em novas experiências mágicas. Como seu gato familiar, sua missão é ajudá-la a preparar poções, encontrar ingredientes raros e descobrir os segredos de antigos grimórios. Explore os arredores, colete recursos e combine elementos para criar receitas mágicas. Afinal, toda grande bruxa precisa de um ajudante à altura!', 29.90, '2026-11-27', 'L', 0.40,
       'Processador dual-core de 2 GHz, 4 GB de RAM, gráficos integrados, 1 GB livre no disco',
       'Processador quad-core de 2,5 GHz, 8 GB de RAM, placa de vídeo com 2 GB, 1 GB livre no disco',
       'public/uploads/capas/capa_familiar_da_bruxa.jpg', 'public/uploads/icones/icone_familiar_da_bruxa.jpg', 'Novo lançamento'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Benicio' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'O Familiar da Bruxa');

INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores
FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'O Familiar da Bruxa' AND u.nome_usuario = 'benicio' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);

INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias
FROM jogos j, categorias c
WHERE j.titulo = 'O Familiar da Bruxa' AND c.nome IN ('Cozy', 'Aventura', 'Indie')
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);

INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas
FROM jogos j, plataformas p
WHERE j.titulo = 'O Familiar da Bruxa' AND p.nome IN ('PC', 'Nintendo Switch')
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);

-- Meta de doações aberta: apoiadores podem ajudar a criadora a fazer o próximo jogo (sem doações fictícias).
INSERT INTO metas_doacao (id_criadores, titulo, descricao, valor_meta, status)
SELECT c.id_criadores, 'Próximas aventuras da bruxa', 'Ajude a criar mais receitas e áreas para o Familiar da Bruxa.', 200.00, 'aberta'
FROM criadores c JOIN usuarios u ON u.id_usuarios = c.id_usuarios
WHERE u.nome_usuario = 'benicio'
  AND NOT EXISTS (SELECT 1 FROM metas_doacao m WHERE m.id_criadores = c.id_criadores AND m.titulo = 'Próximas aventuras da bruxa');

-- 21) Segundo jogo da criadora Benicio: Greenfall
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Greenfall', 'O mundo como conhecemos chegou ao fim após uma misteriosa infecção que se espalha pelo contato com ferimentos. Em meio ao caos, sobreviver significa evitar qualquer machucado, procurar recursos e enfrentar os perigos de um mundo tomado pela contaminação. Quando surge a descoberta de uma planta capaz de reverter a infecção, uma nova esperança nasce. Sua missão é encontrá-la e desenvolver a cura antes que seja tarde demais. O futuro da humanidade está em suas mãos.', 39.90, '2026-11-27', '16', 1.20,
       'Processador quad-core de 2,5 GHz, 8 GB de RAM, placa de vídeo de 2 GB com DirectX 11, 5 GB livres no disco',
       'Processador hexa-core de 3,2 GHz, 16 GB de RAM, placa de vídeo de 6 GB com DirectX 12, 5 GB livres no disco',
       'public/uploads/capas/capa_greenfall.jpg', 'public/uploads/icones/icone_greenfall.jpg', 'Novo lançamento'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Benicio' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Greenfall');

INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores
FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Greenfall' AND u.nome_usuario = 'benicio' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);

INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias
FROM jogos j, categorias c
WHERE j.titulo = 'Greenfall' AND c.nome IN ('Ação', 'Aventura', 'Terror')
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);

INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas
FROM jogos j, plataformas p
WHERE j.titulo = 'Greenfall' AND p.nome IN ('PC', 'PlayStation 5')
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);

-- 22) Terceiro jogo da criadora Benicio: Astral Veil
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Astral Veil', 'Em um mundo onde a magia determina o destino das civilizações, uma jovem maga parte em uma jornada para encontrar sua mãe, desaparecida após um misterioso acontecimento. Com poderes ainda desconhecidos e um passado cheio de segredos, ela precisará explorar reinos, enfrentar criaturas mágicas, dominar novos feitiços e construir alianças pelo caminho. Mas, à medida que se aproxima de seu objetivo, descobre que o desaparecimento de sua mãe esconde algo muito maior do que imaginava.', 34.90, '2026-11-27', '10', 2.50,
       'Processador quad-core de 2,4 GHz, 8 GB de RAM, placa de vídeo de 2 GB com DirectX 11, 6 GB livres no disco',
       'Processador hexa-core de 3,4 GHz, 16 GB de RAM, placa de vídeo de 4 GB com DirectX 12, 6 GB livres no disco',
       'public/uploads/capas/capa_astral_veil.jpg', 'public/uploads/icones/icone_astral_veil.jpg', 'Novo lançamento'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Benicio' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Astral Veil');

INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores
FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Astral Veil' AND u.nome_usuario = 'benicio' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);

INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias
FROM jogos j, categorias c
WHERE j.titulo = 'Astral Veil' AND c.nome IN ('Aventura', 'RPG', 'Ação')
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);

INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas
FROM jogos j, plataformas p
WHERE j.titulo = 'Astral Veil' AND p.nome IN ('PC', 'Nintendo Switch')
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);

-- 23) Quarto jogo da criadora Benicio: Ashes of Time
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Ashes of Time', 'Você é um renomado piloto de automobilismo que, após um acontecimento misterioso, acaba viajando no tempo para uma era medieval dominada por dragões. Em um mundo onde caçadores são considerados lendas, você precisará conquistar seu espaço, enfrentar desafios e construir uma reputação. Será que alguém acostumado a correr contra o tempo conseguirá se tornar uma lenda entre os caçadores de dragões?', 36.90, '2026-11-27', '14', 3.00,
       'Processador quad-core de 2,6 GHz, 8 GB de RAM, placa de vídeo de 2 GB com DirectX 11, 8 GB livres no disco',
       'Processador hexa-core de 3,6 GHz, 16 GB de RAM, placa de vídeo de 6 GB com DirectX 12, 8 GB livres no disco',
       'public/uploads/capas/capa_ashes_of_time.jpg', 'public/uploads/icones/icone_ashes_of_time.jpg', 'Novo lançamento'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Benicio' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Ashes of Time');

INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores
FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Ashes of Time' AND u.nome_usuario = 'benicio' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);

INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias
FROM jogos j, categorias c
WHERE j.titulo = 'Ashes of Time' AND c.nome IN ('Ação', 'Aventura', 'RPG')
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);

INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas
FROM jogos j, plataformas p
WHERE j.titulo = 'Ashes of Time' AND p.nome IN ('PC', 'PlayStation 5')
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);

-- 25) Catálogo inicial: 20 jogos originais de 5 criadores fictícios (contas de demonstração)
INSERT INTO usuarios (nome_usuario, nickname, email, senha, data_nascimento, status, is_admin, precisa_configurar)
SELECT 'pixelfox', 'PixelFox', 'pixelfox@pendente.invalido', '$2y$10$lfBaUDAiKd.HXA8gZ55dg.hly8umIZFihKel9UcsrP.CytHcwxpTe', '1990-01-01', 'ativo', 0, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE nome_usuario = 'pixelfox' OR nickname = 'PixelFox' OR email = 'pixelfox@pendente.invalido');
INSERT INTO criadores (id_usuarios, CPF, conta_bancaria, telefone)
SELECT u.id_usuarios, '00000000011', 'PENDENTE', '0000000011' FROM usuarios u
WHERE u.nome_usuario = 'pixelfox' AND NOT EXISTS (SELECT 1 FROM criadores c WHERE c.id_usuarios = u.id_usuarios);
INSERT INTO desenvolvedoras (nome, data_fundacao, pais)
SELECT 'PixelFox', '2026-01-01', 'BR' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM desenvolvedoras WHERE nome = 'PixelFox');
INSERT INTO usuarios (nome_usuario, nickname, email, senha, data_nascimento, status, is_admin, precisa_configurar)
SELECT 'mirante', 'Mirante Games', 'mirante@pendente.invalido', '$2y$10$lfBaUDAiKd.HXA8gZ55dg.hly8umIZFihKel9UcsrP.CytHcwxpTe', '1990-01-01', 'ativo', 0, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE nome_usuario = 'mirante' OR nickname = 'Mirante Games' OR email = 'mirante@pendente.invalido');
INSERT INTO criadores (id_usuarios, CPF, conta_bancaria, telefone)
SELECT u.id_usuarios, '00000000012', 'PENDENTE', '0000000012' FROM usuarios u
WHERE u.nome_usuario = 'mirante' AND NOT EXISTS (SELECT 1 FROM criadores c WHERE c.id_usuarios = u.id_usuarios);
INSERT INTO desenvolvedoras (nome, data_fundacao, pais)
SELECT 'Mirante Games', '2026-01-01', 'BR' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM desenvolvedoras WHERE nome = 'Mirante Games');
INSERT INTO usuarios (nome_usuario, nickname, email, senha, data_nascimento, status, is_admin, precisa_configurar)
SELECT 'kuro', 'Kuro Studio', 'kuro@pendente.invalido', '$2y$10$lfBaUDAiKd.HXA8gZ55dg.hly8umIZFihKel9UcsrP.CytHcwxpTe', '1990-01-01', 'ativo', 0, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE nome_usuario = 'kuro' OR nickname = 'Kuro Studio' OR email = 'kuro@pendente.invalido');
INSERT INTO criadores (id_usuarios, CPF, conta_bancaria, telefone)
SELECT u.id_usuarios, '00000000013', 'PENDENTE', '0000000013' FROM usuarios u
WHERE u.nome_usuario = 'kuro' AND NOT EXISTS (SELECT 1 FROM criadores c WHERE c.id_usuarios = u.id_usuarios);
INSERT INTO desenvolvedoras (nome, data_fundacao, pais)
SELECT 'Kuro Studio', '2026-01-01', 'BR' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM desenvolvedoras WHERE nome = 'Kuro Studio');
INSERT INTO usuarios (nome_usuario, nickname, email, senha, data_nascimento, status, is_admin, precisa_configurar)
SELECT 'riovede', 'Rio Verde Jogos', 'riovede@pendente.invalido', '$2y$10$lfBaUDAiKd.HXA8gZ55dg.hly8umIZFihKel9UcsrP.CytHcwxpTe', '1990-01-01', 'ativo', 0, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE nome_usuario = 'riovede' OR nickname = 'Rio Verde Jogos' OR email = 'riovede@pendente.invalido');
INSERT INTO criadores (id_usuarios, CPF, conta_bancaria, telefone)
SELECT u.id_usuarios, '00000000014', 'PENDENTE', '0000000014' FROM usuarios u
WHERE u.nome_usuario = 'riovede' AND NOT EXISTS (SELECT 1 FROM criadores c WHERE c.id_usuarios = u.id_usuarios);
INSERT INTO desenvolvedoras (nome, data_fundacao, pais)
SELECT 'Rio Verde Jogos', '2026-01-01', 'BR' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM desenvolvedoras WHERE nome = 'Rio Verde Jogos');
INSERT INTO usuarios (nome_usuario, nickname, email, senha, data_nascimento, status, is_admin, precisa_configurar)
SELECT 'nebula', 'Nebula Cabana', 'nebula@pendente.invalido', '$2y$10$lfBaUDAiKd.HXA8gZ55dg.hly8umIZFihKel9UcsrP.CytHcwxpTe', '1990-01-01', 'ativo', 0, 1 FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM usuarios WHERE nome_usuario = 'nebula' OR nickname = 'Nebula Cabana' OR email = 'nebula@pendente.invalido');
INSERT INTO criadores (id_usuarios, CPF, conta_bancaria, telefone)
SELECT u.id_usuarios, '00000000015', 'PENDENTE', '0000000015' FROM usuarios u
WHERE u.nome_usuario = 'nebula' AND NOT EXISTS (SELECT 1 FROM criadores c WHERE c.id_usuarios = u.id_usuarios);
INSERT INTO desenvolvedoras (nome, data_fundacao, pais)
SELECT 'Nebula Cabana', '2026-01-01', 'BR' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM desenvolvedoras WHERE nome = 'Nebula Cabana');
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Sapo Voador', 'Um sapinho que sonha em voar encontra um velho guarda-chuva mágico no pântano e parte numa jornada por ilhas flutuantes. Pule entre plataformas, aproveite as correntes de vento e colete moscas brilhantes para desbloquear novos caminhos. Cada fase esconde um pequeno segredo, e o caminho até o topo do céu é mais longo do que parece.', 19.90, '2026-11-28', 'L', 0.35,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 1 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 1 GB livres no disco',
       'public/uploads/capas/capa_sapo_voador.jpg', 'public/uploads/icones/icone_sapo_voador.png', 'Indie'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'PixelFox' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Sapo Voador');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Sapo Voador' AND u.nome_usuario = 'pixelfox' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Sapo Voador' AND c.nome = 'Ação'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Sapo Voador' AND c.nome = 'Aventura'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Sapo Voador' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Sapo Voador' AND p.nome = 'Nintendo Switch'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Neon Corrida 2099', 'Em uma metrópole iluminada por luzes de neon, corridas ilegais valem fortunas. Escolha seu veículo, personalize o motor e enfrente rivais em circuitos suspensos sobre a cidade. Ganhe reputação, desbloqueie peças raras e descubra quem comanda as ruas nas noites mais velozes do futuro.', 29.90, '2026-11-28', '10', 4.10,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 4 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 4 GB livres no disco',
       'public/uploads/capas/capa_neon_corrida_2099.jpg', 'public/uploads/icones/icone_neon_corrida_2099.png', 'Destaque'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'PixelFox' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Neon Corrida 2099');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Neon Corrida 2099' AND u.nome_usuario = 'pixelfox' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Neon Corrida 2099' AND c.nome = 'Corrida'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Neon Corrida 2099' AND c.nome = 'Ação'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Neon Corrida 2099' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Neon Corrida 2099' AND p.nome = 'PlayStation 5'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Cofre de Pixels', 'Um cofre antigo guarda os pixels perdidos de um mundo esquecido. Resolva quebra-cabeças de lógica, empurre blocos luminosos e reorganize padrões para liberar cada câmara. Simples de aprender, difícil de dominar, com dezenas de salas que pedem paciência e um olhar atento.', 14.90, '2026-11-28', 'L', 0.20,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 1 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 1 GB livres no disco',
       'public/uploads/capas/capa_cofre_de_pixels.jpg', 'public/uploads/icones/icone_cofre_de_pixels.png', 'Indie'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'PixelFox' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Cofre de Pixels');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Cofre de Pixels' AND u.nome_usuario = 'pixelfox' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Cofre de Pixels' AND c.nome = 'Estratégia'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Cofre de Pixels' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Cofre de Pixels' AND p.nome = 'Mobile'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Relógio de Areia', 'Cada grão de areia conta uma história. Neste puzzle de tempo, você controla o fluxo de uma ampulheta gigante para resgatar viajantes presos entre dimensões. Pause o tempo, inverta a gravidade e planeje cada movimento antes que a areia acabe.', 9.90, '2026-11-28', 'L', 0.25,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 1 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 1 GB livres no disco',
       'public/uploads/capas/capa_relogio_de_areia.jpg', 'public/uploads/icones/icone_relogio_de_areia.png', 'Oferta da semana'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'PixelFox' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Relógio de Areia');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Relógio de Areia' AND u.nome_usuario = 'pixelfox' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Relógio de Areia' AND c.nome = 'Estratégia'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Relógio de Areia' AND c.nome = 'Indie'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Relógio de Areia' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Relógio de Areia' AND p.nome = 'Mobile'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Jardim Suspenso', 'Um pequeno jardim flutua acima das nuvens e precisa ser cuidado. Plante sementes raras, regue com calma, observe as estações mudarem e receba visitantes curiosos que trazem novas espécies. Não há pressa nem derrota: apenas o prazer de ver tudo florescer aos poucos.', 24.90, '2026-11-28', 'L', 1.20,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 1 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 1 GB livres no disco',
       'public/uploads/capas/capa_jardim_suspenso.jpg', 'public/uploads/icones/icone_jardim_suspenso.png', 'Cozy'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Mirante Games' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Jardim Suspenso');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Jardim Suspenso' AND u.nome_usuario = 'mirante' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Jardim Suspenso' AND c.nome = 'Simulação'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Jardim Suspenso' AND c.nome = 'Cozy'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Jardim Suspenso' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Jardim Suspenso' AND p.nome = 'Nintendo Switch'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Cafeteria dos Gatos', 'Abra uma cafeteria aconchegante onde os clientes são gatos muito exigentes. Prepare cafés, bolos e chás, decore o salão e conheça a personalidade de cada felino. Quanto mais os gatos gostam do lugar, mais receitas especiais e histórias da vizinhança você desbloqueia.', 19.90, '2026-11-28', 'L', 0.90,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 1 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 1 GB livres no disco',
       'public/uploads/capas/capa_cafeteria_dos_gatos.jpg', 'public/uploads/icones/icone_cafeteria_dos_gatos.png', 'Cozy'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Mirante Games' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Cafeteria dos Gatos');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Cafeteria dos Gatos' AND u.nome_usuario = 'mirante' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Cafeteria dos Gatos' AND c.nome = 'Simulação'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Cafeteria dos Gatos' AND c.nome = 'Cozy'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Cafeteria dos Gatos' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Cafeteria dos Gatos' AND p.nome = 'Mobile'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Oficina de Trens Antigos', 'Restaure locomotivas do começo do século e monte rotas entre vilarejos esquecidos. Planeje trilhos, administre carvão e água, conecte fábricas e cidades e veja a economia crescer a cada viagem. Uma simulação relaxante para quem gosta de organizar e observar o movimento.', 39.90, '2026-11-28', '10', 3.40,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 3 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 3 GB livres no disco',
       'public/uploads/capas/capa_oficina_de_trens_antigos.jpg', 'public/uploads/icones/icone_oficina_de_trens_antigos.png', 'Novo lançamento'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Mirante Games' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Oficina de Trens Antigos');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Oficina de Trens Antigos' AND u.nome_usuario = 'mirante' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Oficina de Trens Antigos' AND c.nome = 'Simulação'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Oficina de Trens Antigos' AND c.nome = 'Estratégia'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Oficina de Trens Antigos' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Oficina de Trens Antigos' AND p.nome = 'Xbox Series X|S'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Pescaria na Maré Alta', 'Uma vila de pescadores espera por você na beira do mar. Lance a linha no momento certo, conheça os peixes de cada maré, reforme o barco e descubra o que se esconde nas ilhas próximas. Pesca tranquila, com um mundo cheio de pequenas surpresas.', 14.90, '2026-11-28', 'L', 1.60,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 1 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 1 GB livres no disco',
       'public/uploads/capas/capa_pescaria_na_mare_alta.jpg', 'public/uploads/icones/icone_pescaria_na_mare_alta.png', 'Promoção'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Mirante Games' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Pescaria na Maré Alta');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Pescaria na Maré Alta' AND u.nome_usuario = 'mirante' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Pescaria na Maré Alta' AND c.nome = 'Simulação'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Pescaria na Maré Alta' AND c.nome = 'Aventura'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Pescaria na Maré Alta' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Pescaria na Maré Alta' AND p.nome = 'Nintendo Switch'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Sussurros da Casa 9', 'Uma casa abandonada na periferia esconde nove portas e um único segredo. Explore seus corredores em penumbra, decifre bilhetes deixados por moradores que nunca saíram e aprenda a não olhar para trás. Cada sussurro muda o caminho, e nem todas as portas levam de volta à saída.', 34.90, '2026-11-28', '16', 2.30,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 2 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 2 GB livres no disco',
       'public/uploads/capas/capa_sussurros_da_casa_9.jpg', 'public/uploads/icones/icone_sussurros_da_casa_9.png', 'Terror'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Kuro Studio' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Sussurros da Casa 9');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Sussurros da Casa 9' AND u.nome_usuario = 'kuro' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Sussurros da Casa 9' AND c.nome = 'Terror'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Sussurros da Casa 9' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Sussurros da Casa 9' AND p.nome = 'PlayStation 5'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Ecos da Catacumba', 'Desça às catacumbas de uma cidade afundada, onde ecos guardam memórias de quem morreu ali. Monte grupos, escolha habilidades e enfrente criaturas que se alimentam do medo. RPG de exploração sombria, com combate por turnos e uma história que se revela aos poucos.', 29.90, '2026-11-28', '16', 5.00,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 5 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 5 GB livres no disco',
       'public/uploads/capas/capa_ecos_da_catacumba.jpg', 'public/uploads/icones/icone_ecos_da_catacumba.png', 'Premium'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Kuro Studio' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Ecos da Catacumba');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Ecos da Catacumba' AND u.nome_usuario = 'kuro' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Ecos da Catacumba' AND c.nome = 'Terror'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Ecos da Catacumba' AND c.nome = 'RPG'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Ecos da Catacumba' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Ecos da Catacumba' AND p.nome = 'Xbox Series X|S'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Ronda dos Espíritos', 'Como guarda noturno de um cemitério antigo, sua tarefa é manter os espíritos em seus lugares. Patrulhe as alamedas, use lanternas e sinos para afastar as almas inquietas e descubra por que elas nunca descansam. Ação rápida com toques de horror e humor sombrio.', 24.90, '2026-11-28', '14', 2.80,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 2 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 2 GB livres no disco',
       'public/uploads/capas/capa_ronda_dos_espiritos.jpg', 'public/uploads/icones/icone_ronda_dos_espiritos.png', 'Destaque'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Kuro Studio' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Ronda dos Espíritos');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Ronda dos Espíritos' AND u.nome_usuario = 'kuro' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Ronda dos Espíritos' AND c.nome = 'Ação'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Ronda dos Espíritos' AND c.nome = 'Terror'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Ronda dos Espíritos' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Ronda dos Espíritos' AND p.nome = 'Nintendo Switch'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Crônicas de Ferro e Névoa', 'Um reino dividido por uma névoa que apaga a memória de quem a atravessa. Forme sua companhia, escolha alianças difíceis e viaje por montanhas, pântanos e fortalezas em ruínas. RPG de longa duração com decisões que deixam marcas no mundo e nos personagens.', 49.90, '2026-11-28', '12', 8.00,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 8 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 8 GB livres no disco',
       'public/uploads/capas/capa_cronicas_de_ferro_e_nevoa.jpg', 'public/uploads/icones/icone_cronicas_de_ferro_e_nevoa.png', 'Premium'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Kuro Studio' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Crônicas de Ferro e Névoa');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Crônicas de Ferro e Névoa' AND u.nome_usuario = 'kuro' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Crônicas de Ferro e Névoa' AND c.nome = 'RPG'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Crônicas de Ferro e Névoa' AND c.nome = 'Aventura'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Crônicas de Ferro e Névoa' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Crônicas de Ferro e Névoa' AND p.nome = 'PlayStation 5'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Futebol de Rua do Bairro', 'Campinho de terra, traves improvisadas e a turma da rua toda reunida. Dribles, passes curtos e gols de bicicleta valendo a rodada. Monte seu time com os vizinhos, dispute torneios de bairro e veja sua fama crescer entre as janelas da rua.', 17.90, '2026-11-28', 'L', 0.80,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 1 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 1 GB livres no disco',
       'public/uploads/capas/capa_futebol_de_rua_do_bairro.jpg', 'public/uploads/icones/icone_futebol_de_rua_do_bairro.png', 'Oferta da semana'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Rio Verde Jogos' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Futebol de Rua do Bairro');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Futebol de Rua do Bairro' AND u.nome_usuario = 'riovede' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Futebol de Rua do Bairro' AND c.nome = 'Esportes'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Futebol de Rua do Bairro' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Futebol de Rua do Bairro' AND p.nome = 'Mobile'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Trilha das Montanhas Azuis', 'Uma trilha de montanha leva a um mirante escondido. Escale penhascos, atravesse pontes de corda, acampe sob as estrelas e encontre viajantes com histórias para contar. Sinta o vento frio e o silêncio das alturas em uma aventura sem pressa.', 22.90, '2026-11-28', '10', 2.10,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 2 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 2 GB livres no disco',
       'public/uploads/capas/capa_trilha_das_montanhas_azuis.jpg', 'public/uploads/icones/icone_trilha_das_montanhas_azuis.png', 'Novo lançamento'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Rio Verde Jogos' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Trilha das Montanhas Azuis');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Trilha das Montanhas Azuis' AND u.nome_usuario = 'riovede' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Trilha das Montanhas Azuis' AND c.nome = 'Aventura'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Trilha das Montanhas Azuis' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Trilha das Montanhas Azuis' AND p.nome = 'Nintendo Switch'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Raio de Maré', 'Lanchas velozes disputam corridas sobre um mar cheio de correntes e recifes. Aprenda os atalhos de cada baía, ajuste o motor e escape das ondas que mudam a cada volta. Corridas rápidas, simples de pegar e difíceis de vencer.', 12.90, '2026-11-28', 'L', 0.60,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 1 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 1 GB livres no disco',
       'public/uploads/capas/capa_raio_de_mare.jpg', 'public/uploads/icones/icone_raio_de_mare.png', 'Promoção'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Rio Verde Jogos' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Raio de Maré');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Raio de Maré' AND u.nome_usuario = 'riovede' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Raio de Maré' AND c.nome = 'Corrida'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Raio de Maré' AND c.nome = 'Esportes'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Raio de Maré' AND p.nome = 'Mobile'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Raio de Maré' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Clube da Estratégia Florestal', 'Uma floresta precisa de guardiões e você é o novo líder do clube. Planeje expedições, distribua recursos entre as clareiras, negocie com os animais e proteja as nascentes contra os incêndios. Estratégia por turnos com decisões que afetam o equilíbrio do bosque.', 27.90, '2026-11-28', '12', 3.00,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 3 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 3 GB livres no disco',
       'public/uploads/capas/capa_clube_da_estrategia_florestal.jpg', 'public/uploads/icones/icone_clube_da_estrategia_florestal.png', 'Estratégia'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Rio Verde Jogos' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Clube da Estratégia Florestal');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Clube da Estratégia Florestal' AND u.nome_usuario = 'riovede' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Clube da Estratégia Florestal' AND c.nome = 'Estratégia'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Clube da Estratégia Florestal' AND c.nome = 'Simulação'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Clube da Estratégia Florestal' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Clube da Estratégia Florestal' AND p.nome = 'Xbox Series X|S'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Pequena Nave, Grande Sonho', 'Uma nave minúscula decide explorar o espaço profundo pela primeira vez. Cada planeta visitado revela um novo amigo, uma nova paisagem e uma pergunta sobre o que existe além das estrelas. Um jogo de exploração calmo, feito para ser aproveitado devagar.', 11.90, '2026-11-28', 'L', 0.50,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 1 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 1 GB livres no disco',
       'public/uploads/capas/capa_pequena_nave_grande_sonho.jpg', 'public/uploads/icones/icone_pequena_nave_grande_sonho.png', 'Indie'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Nebula Cabana' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Pequena Nave, Grande Sonho');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Pequena Nave, Grande Sonho' AND u.nome_usuario = 'nebula' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Pequena Nave, Grande Sonho' AND c.nome = 'Aventura'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Pequena Nave, Grande Sonho' AND c.nome = 'Indie'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Pequena Nave, Grande Sonho' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Pequena Nave, Grande Sonho' AND p.nome = 'Mobile'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Constelação Perdida', 'Ao acordar em uma estação espacial abandonada, você descobre que as estrelas do céu desapareceram. Reúna tripulantes, reative antigos satélites e atravesse setores sem luz para descobrir o que apagou o universo. RPG de ficção científica com missões, diálogos e escolhas.', 44.90, '2026-11-28', '12', 6.50,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 6 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 6 GB livres no disco',
       'public/uploads/capas/capa_constelacao_perdida.jpg', 'public/uploads/icones/icone_constelacao_perdida.png', 'Premium'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Nebula Cabana' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Constelação Perdida');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Constelação Perdida' AND u.nome_usuario = 'nebula' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Constelação Perdida' AND c.nome = 'RPG'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Constelação Perdida' AND c.nome = 'Aventura'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Constelação Perdida' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Constelação Perdida' AND p.nome = 'PlayStation 5'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Colônia Lunar 3', 'Mantenha uma colônia na Lua funcionando: produza oxigênio, cultive alimentos, expanda os módulos e negocie com a Terra. Cada decisão equilibra recursos, energia e a saúde dos colonos. Simulação de gestão com eventos imprevisíveis e muitos caminhos de crescimento.', 36.90, '2026-11-28', '14', 4.50,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 4 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 4 GB livres no disco',
       'public/uploads/capas/capa_colonia_lunar_3.jpg', 'public/uploads/icones/icone_colonia_lunar_3.png', 'Simulação'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Nebula Cabana' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Colônia Lunar 3');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Colônia Lunar 3' AND u.nome_usuario = 'nebula' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Colônia Lunar 3' AND c.nome = 'Simulação'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Colônia Lunar 3' AND c.nome = 'Estratégia'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Colônia Lunar 3' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Colônia Lunar 3' AND p.nome = 'Xbox Series X|S'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos (id_desenvolvedoras, id_publicadoras, titulo, descricao, preco, data_lancamento, classificacao_etaria, tamanho_download, requisitos_minimos, requisitos_recomendados, capa, icone, tag)
SELECT d.id_desenvolvedoras, p.id_publicadoras, 'Ritmo do Crepúsculo', 'Um mundo que pulsa no compasso de uma música antiga. Acerte os ritmos, esquive dos inimigos que surgem entre os batimentos e libere os sons adormecidos de cada fase. Ação musical com trilha que muda conforme você avança.', 16.90, '2026-11-28', '10', 1.80,
       'Processador dual-core de 2,4 GHz, 4 GB de RAM, gráficos integrados, 1 GB livres no disco',
       'Processador quad-core de 3,0 GHz, 8 GB de RAM, placa de vídeo de 2 GB, 1 GB livres no disco',
       'public/uploads/capas/capa_ritmo_do_crepusculo.jpg', 'public/uploads/icones/icone_ritmo_do_crepusculo.png', 'Indie'
FROM desenvolvedoras d, publicadoras p
WHERE d.nome = 'Nebula Cabana' AND p.nome = 'Autopublicado'
  AND NOT EXISTS (SELECT 1 FROM jogos WHERE titulo = 'Ritmo do Crepúsculo');
INSERT INTO jogos_criadores (id_jogos, id_criadores)
SELECT j.id_jogos, c.id_criadores FROM jogos j, criadores c, usuarios u
WHERE j.titulo = 'Ritmo do Crepúsculo' AND u.nome_usuario = 'nebula' AND c.id_usuarios = u.id_usuarios
  AND NOT EXISTS (SELECT 1 FROM jogos_criadores x WHERE x.id_jogos = j.id_jogos AND x.id_criadores = c.id_criadores);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Ritmo do Crepúsculo' AND c.nome = 'Ação'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_categorias (id_jogos, id_categorias)
SELECT j.id_jogos, c.id_categorias FROM jogos j, categorias c
WHERE j.titulo = 'Ritmo do Crepúsculo' AND c.nome = 'Indie'
  AND NOT EXISTS (SELECT 1 FROM jogos_categorias x WHERE x.id_jogos = j.id_jogos AND x.id_categorias = c.id_categorias);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Ritmo do Crepúsculo' AND p.nome = 'PC'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);
INSERT INTO jogos_plataformas (id_jogos, id_plataformas)
SELECT j.id_jogos, p.id_plataformas FROM jogos j, plataformas p
WHERE j.titulo = 'Ritmo do Crepúsculo' AND p.nome = 'Nintendo Switch'
  AND NOT EXISTS (SELECT 1 FROM jogos_plataformas x WHERE x.id_jogos = j.id_jogos AND x.id_plataformas = p.id_plataformas);

-- 26) Desenvolvedoras e publicadoras passam a pertencer a quem as cadastrou
SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'desenvolvedoras' AND COLUMN_NAME = 'id_usuarios') = 0,
             'ALTER TABLE desenvolvedoras ADD COLUMN id_usuarios INT NULL',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;
SET @s := IF((SELECT COUNT(*) FROM information_schema.COLUMNS
              WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'publicadoras' AND COLUMN_NAME = 'id_usuarios') = 0,
             'ALTER TABLE publicadoras ADD COLUMN id_usuarios INT NULL',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;
SET @s := IF((SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS
              WHERE CONSTRAINT_SCHEMA = DATABASE() AND TABLE_NAME = 'desenvolvedoras' AND CONSTRAINT_NAME = 'fk_desenvolvedoras_dono') = 0,
             'ALTER TABLE desenvolvedoras ADD CONSTRAINT fk_desenvolvedoras_dono FOREIGN KEY (id_usuarios) REFERENCES usuarios (id_usuarios) ON DELETE SET NULL',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;
SET @s := IF((SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS
              WHERE CONSTRAINT_SCHEMA = DATABASE() AND TABLE_NAME = 'publicadoras' AND CONSTRAINT_NAME = 'fk_publicadoras_dono') = 0,
             'ALTER TABLE publicadoras ADD CONSTRAINT fk_publicadoras_dono FOREIGN KEY (id_usuarios) REFERENCES usuarios (id_usuarios) ON DELETE SET NULL',
             'DO 0');
PREPARE st FROM @s; EXECUTE st; DEALLOCATE PREPARE st;


UPDATE desenvolvedoras d JOIN usuarios u ON u.nickname = d.nome
SET d.id_usuarios = u.id_usuarios
WHERE d.id_usuarios IS NULL;
UPDATE publicadoras p
SET p.id_usuarios = (SELECT a.id_usuarios FROM usuarios a WHERE a.nome_usuario = 'admin' LIMIT 1)
WHERE p.nome = 'Autopublicado' AND p.id_usuarios IS NULL;


CREATE TABLE IF NOT EXISTS pedidos_recuperacao (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    id_usuarios INT NOT NULL,
    criado_em DATETIME DEFAULT CURRENT_TIMESTAMP,
    status ENUM('pendente','atendido','cancelado') NOT NULL DEFAULT 'pendente',
    atendido_em DATETIME NULL,
    FOREIGN KEY (id_usuarios) REFERENCES usuarios (id_usuarios) ON DELETE CASCADE
) ENGINE=InnoDB;
