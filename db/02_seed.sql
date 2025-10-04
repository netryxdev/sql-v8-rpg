-- -------------------------
-- Categorias de carro
-- -------------------------
INSERT INTO t_carro_categoria (nm_carro_categoria)
VALUES
    ('popular'),
    ('luxo'),
    ('esportivo'),
    ('clássico');

-- -------------------------
-- Marcas de carro
-- -------------------------
INSERT INTO t_carro_marca (nm_carro_marca)
VALUES
    ('Volkswagen'),
    ('Toyota'),
    ('Honda'),
    ('Chevrolet'),
    ('Fiat');

-- -------------------------
-- Carros
-- -------------------------
INSERT INTO t_carro (nm_modelo, ano, id_marca, id_categoria, nm_imagem, fl_premium)
VALUES
    ('Fusca', 1976, 1, 1, 'https://lartbr.com.br/wp-content/uploads/2023/03/IMG_6471-1.jpg', false),
    ('Gol', 2010, 1, 1, 'https://s2-autoesporte.glbimg.com/SJLwHlPNB5znk7E8PpNWqqsg9Tc=/0x0:620x413/984x0/smart/filters:strip_icc()/i.s3.glbimg.com/v1/AUTH_cf9d035bf26b4646b105bd958f32089d/internal_photos/bs/2020/P/l/lFtMXUQ3iBSHZwVeaFqw/2018-03-29-golfrente.jpg', false),
    ('Polo', 2004, 1, 1, 'https://img.olx.com.br/thumbs700x500/50/503561553978632.webp', false),
    ('Classic', 2007, 4, 1, 'https://guiadeusados.com.br/wp-content/uploads/2023/07/Chevrolet-Classic-Super-2007-1-jpg.webp', false),
    ('Civic', 2008, 3, 1, 'https://i.pinimg.com/1200x/22/73/7e/22737ed4287eb5a8a622df5fad485834.jpg', false);

-- -------------------------
-- Tipos de item
-- -------------------------
INSERT INTO t_tipo_item (nm_tipo_item) VALUES
('consumivel'),
('peca');

-- -------------------------
-- Itens e Peças
-- -------------------------
INSERT INTO t_item (nm_item, id_tipo_item, qt_slot_ocupada, vl_preco, nm_descricao) VALUES
('Óleo 5W30', 1, 1, 50.00, 'Óleo sintético para motores 1.0 a 2.0'),
('Pneus 185/60 R14', 1, 2, 300.00, 'Pneus comuns para carros populares'),
('Pastilhas de freio', 1, 1, 150.00, 'Pastilhas de freio dianteiras'),
('Filtro de óleo', 1, 1, 35.00, 'Filtro de óleo para motores 1.0 a 2.0'),
('Filtro de ar', 1, 1, 25.00, 'Filtro de ar para carros populares'),
('Velas de ignição', 1, 1, 20.00, 'Jogo de velas para motores 1.0 a 2.0'),
('Amortecedor dianteiro', 2, 3, 450.00, 'Amortecedor dianteiro de carro popular'),
('Amortecedor traseiro', 2, 3, 400.00, 'Amortecedor traseiro de carro popular'),
('Bateria 60Ah', 2, 2, 350.00, 'Bateria automotiva 60Ah'),
('Correia dentada', 2, 2, 250.00, 'Correia dentada para motores 1.0 a 2.0');

-- -------------------------
-- Usuário inicial
-- -------------------------
INSERT INTO t_usuario (nm_email, nm_usuario, nm_senha) VALUES
('admin@oficina.com', 'admin', '123123');

-- -------------------------
-- Oficina inicial
-- -------------------------
INSERT INTO t_oficina (nm_oficina) VALUES
('Oficina do Admin');

-- -------------------------
-- Estabelecimento inicial
-- -------------------------
INSERT INTO t_estabelecimento (id_oficina, nm_estabelecimento) VALUES
(1, 'Oficina Central');

-- -------------------------
-- Equipamentos iniciais
-- -------------------------
INSERT INTO t_equipamento (nm_equipamento, qt_espaco, vl_equipamento, vel_servico_bonus, nm_descricao, qt_slot_item_libera) VALUES
('Elevador', 3, 1500.00, 20, 'Permite elevar carros para manutenção', 0),
('Macaco Hidráulico', 1, 500.00, 10, 'Permite levantar carros manualmente', 0),
('Banco de ferramentas', 2, 0, 0, 'Permite armazenar itens', 5);

-- -------------------------
-- Serviços iniciais
-- -------------------------
INSERT INTO t_servico (nm_servico, vl_preco, qt_duracao_minutos) VALUES
('Troca de óleo', 100.00, 30),
('Troca de pneus', 250.00, 90),
('Alinhamento e balanceamento', 150.00, 60),
('Revisão completa', 600.00, 240);

-- -------------------------
-- Clientes iniciais
-- -------------------------
INSERT INTO t_cliente (nm_cliente, id_carro, ds_problema) VALUES
('João Beltrão', 2, 'Precisa trocar os pneus'),
('Maria Oliveira', 5, 'Troca de óleo e revisão'),
('Carlos Souza', 3, 'Direção puxando para a esquerda'),
('Ana Paula', 4, 'Revisão completa de viagem');

-- -------------------------
-- Problemas vinculados ao serviço correto
-- -------------------------
INSERT INTO t_problema (id_cliente, nm_problema, id_servico) VALUES
(1, 'Troca de pneus', 2),
(2, 'Troca de óleo', 1),
(2, 'Revisão completa', 4),
(3, 'Alinhamento e balanceamento', 3),
(4, 'Revisão completa', 4);

-- -------------------------
-- Problemas itens necessários
-- -------------------------
INSERT INTO t_problema_item (id_problema, id_item, qt) VALUES
(1, 2, 4), -- Pneus
(2, 1, 1), -- Óleo
(3, 1, 1), -- Óleo para revisão
(3, 3, 1), -- Pastilhas
(4, 5, 1), -- Filtro de ar
(5, 1, 1), -- Óleo
(5, 3, 1); -- Pastilhas

-- -------------------------
-- Status inicial
-- -------------------------
INSERT INTO t_status (nm_status) VALUES
('Pendente'),
('Em execuão'),
('Concluído');

-- -------------------------
-- Ordens de serviço
-- -------------------------
INSERT INTO t_ordem_servico (id_cliente, id_oficina, id_status, dt_inicio, dt_fim) VALUES
(1, 1, 1, NULL, NULL),
(2, 1, 1, NULL, NULL),
(3, 1, 1, NULL, NULL),
(4, 1, 1, NULL, NULL);

-- -------------------------
-- Ordem de serviço problemas
-- -------------------------
INSERT INTO t_ordem_servico_problema (id_ordem_servico, id_problema, id_status) VALUES
(1, 1, 1),
(2, 2, 1),
(2, 3, 1),
(3, 4, 1),
(4, 5, 1);
