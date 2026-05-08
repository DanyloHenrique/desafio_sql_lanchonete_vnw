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