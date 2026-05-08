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