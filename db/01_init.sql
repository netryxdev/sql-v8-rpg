-- ========================================
-- INIT - Banco de dados Oficina Mecânica RPG
-- ========================================

-- -------------------------
-- Usuário
-- -------------------------
CREATE TABLE t_usuario (
    id_usuario SERIAL PRIMARY KEY,
    nm_email VARCHAR(150) UNIQUE NOT NULL,
    nm_usuario VARCHAR(50) NOT NULL, -- nome de exibição
    nm_senha VARCHAR(255) NOT NULL, -- senha hash
    dt_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------
-- Oficina
-- -------------------------
CREATE TABlE t_oficina_nivel (
    id_oficina_nivel SERIAL PRIMARY KEY,
    nm_oficina_nivel VARCHAR(100) NOT NULL,
    qt_vagas INT NOT NULL DEFAULT 1, -- quantos carros podem ser atendidos ao mesmo tempo
    qt_espaco INT NOT NULL DEFAULT 3
);

CREATE TABLE t_oficina (
    id_oficina SERIAL PRIMARY KEY,
    nm_oficina VARCHAR(100) NOT NULL,
    qt_estabelecimento INT NOT NULL DEFAULT 1,
    vl_dinheiro NUMERIC(12,2) NOT NULL DEFAULT 500.00, -- saldo inicial
    dt_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE t_equipamento (
    id_equipamento SERIAL PRIMARY KEY,
    nm_equipamento VARCHAR(100) NOT NULL,
    qt_espaco INT NOT NULL DEFAULT 1, -- tamanho do equipamento que ocupa no espaco da oficina
    vl_equipamento NUMERIC(12,2) DEFAULT NULL, 
    vel_servico_bonus INT NULL,
    nm_descricao VARCHAR(300) DEFAULT NULL,
    qt_slot_item_libera INT DEFAULT NULL,
    dt_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE t_oficina_equipamento (
    id_oficina_equipamento SERIAL PRIMARY KEY,
    id_oficina INT NOT NULL REFERENCES t_oficina(id_oficina),
    id_equipamento INT NOT NULL REFERENCES t_equipamento(id_equipamento),
    dt_compra TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE t_estabelecimento (
    id_estabelecimento SERIAL PRIMARY KEY,
    id_oficina INT NOT NULL REFERENCES t_oficina(id_oficina),
    qt_vagas INT NOT NULL DEFAULT 1, -- quantos carros podem ser atendidos ao mesmo tempo
    qt_espaco INT NOT NULL DEFAULT 3, -- quantos carros podem ser atendidos ao mesmo tempo
    qt_slots INT NOT NULL DEFAULT 5, -- numero de slots para equipamentos
    nm_estabelecimento VARCHAR(100) NOT NULL,
    qt_estabelecimento INT NOT NULL DEFAULT 1,
    vl_dinheiro NUMERIC(12,2) NOT NULL DEFAULT 500.00, -- saldo inicial
    dt_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------
-- Tipo de item (consumível ou peça)
-- -------------------------
CREATE TABLE t_tipo_item (
    id_tipo_item SERIAL PRIMARY KEY,
    nm_tipo_item VARCHAR(50) NOT NULL -- 'consumivel' ou 'peca'
);

-- -------------------------
-- Itens e peças unificados
-- -------------------------
CREATE TABLE t_item (
    id_item SERIAL PRIMARY KEY,
    nm_item VARCHAR(100) NOT NULL,
    id_tipo_item INT NOT NULL REFERENCES t_tipo_item(id_tipo_item),
    qt_slot_ocupada INT NOT NULL DEFAULT 1, -- quantos slots ocupam no estoque
    vl_preco NUMERIC(12,2) NOT NULL,
    nm_descricao VARCHAR(300),
    dt_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------
-- Inventário de itens
-- -------------------------
CREATE TABLE t_inventario_item (
    id_inventario_item SERIAL PRIMARY KEY,
    id_estabelecimento INT NOT NULL REFERENCES t_estabelecimento(id_estabelecimento),
    id_oficina INT NOT NULL REFERENCES t_oficina(id_oficina),
    id_item INT NOT NULL REFERENCES t_item(id_item),
    qt INT NOT NULL DEFAULT 1,
    dt_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------
-- Cliente
-- -------------------------
CREATE TABLE t_cliente (
    id_cliente SERIAL PRIMARY KEY,
    nm_cliente VARCHAR(100) NOT NULL,
    id_carro INT NOT NULL REFERENCES t_carro(id_carro),
    ds_problema TEXT NOT NULL,
    dt_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------
-- Carro
-- -------------------------
CREATE TABLE t_carro (
    id_carro SERIAL PRIMARY KEY,
    nm_modelo VARCHAR(100) NOT NULL,
    ano SMALLINT,
    id_marca INT NOT NULL,
    id_categoria INT NOT NULL, -- popular, luxo, esportivo, clássico
    nm_imagem VARCHAR(255) DEFAULT NULL, -- link da imagem
    fl_premium BOOLEAN DEFAULT FALSE,
    dt_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE t_carro_marca (
    id_carro_marca SERIAL PRIMARY KEY,
    nm_carro_marca VARCHAR(100) NOT NULL
);

CREATE TABLE t_carro_categoria (
    id_carro_categoria SERIAL PRIMARY KEY,
    nm_carro_categoria VARCHAR(100) NOT NULL
);

-- -------------------------
-- Serviço
-- -------------------------
CREATE TABLE t_servico (
    id_servico SERIAL PRIMARY KEY,
    nm_servico VARCHAR(100) NOT NULL,
    vl_preco NUMERIC(10,2) NOT NULL,
    qt_duracao_minutos INT NOT NULL, -- duração do serviço em minutos
    dt_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- -------------------------
-- Status da OS
-- -------------------------
CREATE TABLE t_status (
    id_status SERIAL PRIMARY KEY,
    nm_status VARCHAR(50) NOT NULL -- 'pendente', 'em_execucao', 'concluido', etc
);

-- -------------------------
-- Ordem de Serviço (OS) atualizada
-- -------------------------
CREATE TABLE t_ordem_servico (
    id_ordem_servico BIGSERIAL PRIMARY KEY,
    id_cliente INT NOT NULL REFERENCES t_cliente(id_cliente),
    id_oficina INT NOT NULL REFERENCES t_oficina(id_oficina),
    id_status INT NOT NULL REFERENCES t_status(id_status),
    dt_inicio TIMESTAMP,
    dt_fim TIMESTAMP,
    dt_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE t_problema (
    id_problema SERIAL PRIMARY KEY,
    id_cliente INT NOT NULL REFERENCES t_cliente(id_cliente),
    nm_problema VARCHAR(100) NOT NULL, -- Ex: "Troca de óleo"
    id_servico INT NOT NULL REFERENCES t_servico(id_servico), -- serviço correto
    dt_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE t_ordem_servico_problema (
    id_ordem_servico_problema SERIAL PRIMARY KEY,
    id_ordem_servico INT NOT NULL REFERENCES t_ordem_servico(id_ordem_servico),
    id_problema INT NOT NULL REFERENCES t_problema(id_problema),
    id_status INT NOT NULL REFERENCES t_status(id_status) DEFAULT 1,
);

CREATE TABLE t_problema_item (
    id_problema_item SERIAL PRIMARY KEY,
    id_problema INT NOT NULL REFERENCES t_problema(id_problema),
    id_item INT NOT NULL REFERENCES t_item(id_item),
    qt INT NOT NULL DEFAULT 1 -- quantidade necessária
);

