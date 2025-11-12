-- 1. Criação das Tabelas (DDL)

-- Tabela para armazenar os produtos (itens do cardápio)
CREATE TABLE produtos (
    produto_id INT PRIMARY KEY AUTO_INCREMENT,
    nome_produto VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    preco DECIMAL(10, 2) NOT NULL
);

-- Tabela para armazenar os pedidos dos clientes
CREATE TABLE pedidos (
    pedido_id INT PRIMARY KEY AUTO_INCREMENT,
    nome_cliente VARCHAR(150) NOT NULL,
    data_pedido DATETIME NOT NULL
);

-- Tabela de ligação (Junction Table) para o relacionamento N:N
CREATE TABLE pedidos_itens (
    pedido_id INT,
    produto_id INT,
    quantidade INT NOT NULL,
    
    FOREIGN KEY (pedido_id) REFERENCES pedidos(pedido_id),
    FOREIGN KEY (produto_id) REFERENCES produtos(produto_id),
    PRIMARY KEY (pedido_id, produto_id)
);


-- 2. Inserção de Dados (DML)

-- Inserindo 3 produtos
INSERT INTO produtos (nome_produto, categoria, preco) 
VALUES 
('Café Espresso', 'Bebidas', 6.50),
('Pão de Queijo', 'Salgados', 4.00),
('Bolo de Fubá', 'Doces', 7.00);

-- Inserindo 3 pedidos
INSERT INTO pedidos (nome_cliente, data_pedido) 
VALUES 
('Maria Oliveira', '2025-11-10 09:30:00'),
('João Santos', '2025-11-10 09:35:00'),
('Pedro Almeida', '2025-11-11 10:00:00');

-- Inserindo registros na tabela de ligação (pedidos_itens)
INSERT INTO pedidos_itens (pedido_id, produto_id, quantidade) 
VALUES 
(1, 1, 1), -- Pedido 1 comprou 1x 'Café Espresso'
(1, 2, 2), -- Pedido 1 comprou 2x 'Pão de Queijo'
(2, 1, 1), -- Pedido 2 comprou 1x 'Café Espresso'
(3, 3, 1), -- Pedido 3 comprou 1x 'Bolo de Fubá'
(3, 1, 1); -- Pedido 3 comprou 1x 'Café Espresso'
