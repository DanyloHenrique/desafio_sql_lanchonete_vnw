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


