CREATE TYPE "tipoPedido" AS ENUM ('ENTREGA', 'CONSUMO_LOCAL');
CREATE TYPE "statusPedido" AS ENUM ('PENDENTE', 'PREPARANDO', 'PRONTO', 'ENTREGUE');

CREATE TABLE clientes (
  id SERIAL PRIMARY KEY NOT NULL,
  nome TEXT NOT NULL,
  telefone VARCHAR(11) NOT NULL
);

CREATE TABLE categorias (
  id SERIAL PRIMARY KEY,
  nome TEXT NOT NULL
);

CREATE TABLE produtos (
  id SERIAL PRIMARY KEY NOT NULL,
  nome VARCHAR(50) NOT NULL,
  preco DECIMAL(10, 2) NOT NULL CHECK(preco >= 0),
  visivel BOOLEAN DEFAULT TRUE NOT NULL,
  criado_em TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
  
  categoria_id INT,
  CONSTRAINT fk_produto_categoria FOREIGN KEY (categoria_id) REFERENCES categorias(id)
);


CREATE TABLE pedidos (
  id SERIAL PRIMARY KEY NOT NULL,
  status "statusPedido" NOT NULL DEFAULT 'PENDENTE',
  tipo "tipoPedido" NOT NULL,
  criado_em TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

  
  cliente_id INT,
  CONSTRAINT fk_pedido_cliente FOREIGN KEY (cliente_id) REFERENCES clientes(id) ON DELETE CASCADE
);

CREATE TABLE produtos_pedidos (
  id SERIAL PRIMARY KEY NOT NULL,
  quantidade INT NOT NULL CHECK(quantidade > 0),
  preco_unitario DECIMAL(10, 2) NOT NULL CHECK(preco_unitario >= 0),
  criado_em TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

  
  pedido_id INT,
  CONSTRAINT fk_pedido FOREIGN KEY (pedido_id) REFERENCES pedidos(id) ON DELETE CASCADE,
  
  produto_id INT,
  CONSTRAINT fk_produto FOREIGN KEY (produto_id) REFERENCES produtos(id)
);

-- =========================================
-- INSERTS

INSERT INTO categorias (nome) VALUES
('Hambúrgueres'),
('Bebidas'),
('Acompanhamentos'),
('Sobremesas');


INSERT INTO clientes (nome, telefone) VALUES
('João Silva', '11999990001'),
('Maria Souza', '11999990002'),
('Bruno Henrique', '11999990003'),
('Ana Costa', '11999990004'),
('Pedro Santos', '11999990005'),
('Lucas Pereira', '11999990006'),
('Fernanda Lima', '11999990007'),
('Rafael Almeida', '11999990008'),
('Juliana Rocha', '11999990009'),
('Bruno Martins', '11999990010');


INSERT INTO produtos (nome, preco, categoria_id) VALUES
('Hambúrguer Clássico', 15.90, 1),
('X-Bacon', 18.50, 1),
('X-Tudo', 22.00, 1),
('Refrigerante Lata', 6.00, 2),
('Suco Natural', 8.00, 2),
('Batata Frita', 10.00, 3),
('Onion Rings', 12.00, 3),
('Brownie', 9.00, 4);

INSERT INTO pedidos (cliente_id, tipo, status) VALUES
(1,'CONSUMO_LOCAL','PENDENTE'),
(2,'ENTREGA','PREPARANDO'),
(3,'CONSUMO_LOCAL','PRONTO'),
(4,'ENTREGA','ENTREGUE'),
(5,'CONSUMO_LOCAL','PENDENTE'),
(6,'ENTREGA','PREPARANDO'),
(7,'CONSUMO_LOCAL','PRONTO'),
(8,'ENTREGA','ENTREGUE'),
(9,'CONSUMO_LOCAL','PENDENTE'),
(10,'ENTREGA','PREPARANDO'),
(1,'ENTREGA','ENTREGUE'),
(2,'CONSUMO_LOCAL','PRONTO'),
(3,'ENTREGA','PREPARANDO'),
(4,'CONSUMO_LOCAL','PENDENTE'),
(5,'ENTREGA','ENTREGUE'),
(6,'CONSUMO_LOCAL','PRONTO'),
(7,'ENTREGA','PREPARANDO'),
(8,'CONSUMO_LOCAL','PENDENTE'),
(9,'ENTREGA','ENTREGUE'),
(10,'CONSUMO_LOCAL','PRONTO');

INSERT INTO produtos_pedidos (pedido_id, produto_id, quantidade, preco_unitario) VALUES
(1,1,2,15.90),(1,6,1,10.00),
(2,2,1,18.50),(2,4,2,6.00),
(3,3,1,22.00),(3,5,1,8.00),
(4,1,1,15.90),(4,4,2,6.00),
(5,2,2,18.50),(5,6,1,10.00),
(6,3,1,22.00),(6,5,2,8.00),
(7,1,1,15.90),(7,7,1,12.00),
(8,2,1,18.50),(8,4,1,6.00),
(9,3,2,22.00),(9,8,1,9.00),
(10,1,1,15.90),(10,5,1,8.00),
(11,2,1,18.50),(11,6,2,10.00),
(12,3,1,22.00),(12,4,1,6.00),
(13,1,2,15.90),(13,5,1,8.00),
(14,2,1,18.50),(14,7,1,12.00),
(15,3,1,22.00),(15,6,1,10.00),
(16,1,1,15.90),(16,8,1,9.00),
(17,2,2,18.50),(17,4,2,6.00),
(18,3,1,22.00),(18,5,1,8.00),
(19,1,1,15.90),(19,6,1,10.00),
(20,2,1,18.50),(20,7,1,12.00);


-- =========================================
-- QUERYS

SELECT * FROM clientes;
SELECT * FROM produtos;
SELECT * FROM pedidos;

--  ========= PEDIDOS ==================

-- Quantidade de pedidos
SELECT 
  COUNT(*) as qtDePedidos
FROM pedidos;

-- pedidos por status
SELECT 
  status,
  count (*) as qtd
FROM pedidos
GROUP BY status;

-- pedidos por tipo (entrega ou consumo local)
SELECT 
  tipo,
  count (*) AS qtd
FROM pedidos
GROUP BY tipo;


--  ========= PRODUTOS ==================

-- Quantidade de vezes que cada produto foi pedido
SELECT 
  t1.produto_id,
  t2.nome,
  count (*) AS qtd
FROM produtos_pedidos AS t1
JOIN produtos AS t2
ON t1.produto_id = t2.id
  
GROUP BY t1.produto_id, t2.nome

ORDER BY qtd DESC;

-- valor total de cada produto
SELECT 
  t1.produto_id,
  t2.nome,
  sum(t1.preco_unitario) AS "valorTotal",
  ROUND(avg(t1.preco_unitario), 2) AS "valorMedio",
  sum(t1.preco_unitario * t1.quantidade) AS "faturamento"
FROM produtos_pedidos AS t1
JOIN produtos AS t2
ON t1.produto_id = t2.id

GROUP BY t1.produto_id, t2.nome;


--  ========= CLIENTES ==================

-- Lista de clientes com mais compras

SELECT 
  t1.cliente_id,
  t2.nome,
  COUNT (*)
FROM pedidos AS t1
LEFT JOIN clientes AS t2
ON t1.cliente_id = t2.id
GROUP BY t1.cliente_id, t2.nome;



-- quantidade de cada produto comprado por cada cliente

WITH join_pedido_cliente AS (
  SELECT 
    t1.id AS "id_pedido",
    t1.cliente_id AS "id_cliente",
    t2.nome
  FROM pedidos AS t1
  LEFT JOIN clientes AS t2
  ON t1.cliente_id = t2.id
),

join_cliente_produto AS (
  SELECT 
    t3.id_cliente,
    t3.nome,
    t4.produto_id,
    count(t4.produto_id) AS "qtdComprado"
  FROM join_pedido_cliente AS t3
  LEFT JOIN produtos_pedidos AS t4
  ON t3.id_pedido = t4.pedido_id
  GROUP BY t3.nome, t3.id_cliente, t4.produto_id 
)

SELECT 
    t5.id_cliente,
    t5.nome AS "nomeCliente",
    t5."qtdComprado",
    t6.nome AS "nomeProduto",
    t6.preco,
    t6.id AS "id_produto"
FROM join_cliente_produto AS t5
LEFT JOIN produtos AS t6
ON t5.produto_id = t6.id;

-- Produto preferido de cada cliente
WITH join_pedido_cliente AS (
  SELECT 
    t1.id AS "id_pedido",
    t1.cliente_id AS "id_cliente",
    t2.nome
  FROM pedidos AS t1
  LEFT JOIN clientes AS t2
  ON t1.cliente_id = t2.id
),

join_cliente_produto_pedido AS (
  SELECT 
    t3.id_cliente,
    t3.nome,
    t4.produto_id,
    count(t4.produto_id) AS "qtdComprado"
  FROM join_pedido_cliente AS t3
  LEFT JOIN produtos_pedidos AS t4
  ON t3.id_pedido = t4.pedido_id
  GROUP BY t3.nome, t3.id_cliente, t4.produto_id 
),

  
produto_por_cliente AS ( SELECT 
    t5.id_cliente,
    t5.nome AS "nomeCliente",
    t5."qtdComprado",
    t6.nome AS "nomeProduto",
    t6.preco,
    t6.id AS "id_produto"
FROM join_cliente_produto_pedido AS t5
LEFT JOIN produtos AS t6
ON t5.produto_id = t6.id
),

rn_cliente_produto AS (
  SELECT *,
    row_number() OVER (PARTITION BY id_cliente ORDER BY "qtdComprado" DESC) AS "rn"
  FROM produto_por_cliente
)

SELECT *
FROM rn_cliente_produto
WHERE rn = 1