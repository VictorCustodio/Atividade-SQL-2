-- Atividade: Operações de Manipulação de Dados (DML) e Consultas
-- Assunção: esquema MySQL (AUTO_INCREMENT, DATETIME). Ajuste sintaxe se usar outro SGDB.

-- 1) Exemplos de INSERT (novos registros)
INSERT INTO produtos (nome_produto, categoria, preco)
VALUES
	('Xícara de Chá', 'Bebidas', 5.00),
	('Sanduíche Natural', 'Salgados', 9.50);

INSERT INTO pedidos (nome_cliente, data_pedido)
VALUES ('Ana Costa', '2025-11-11 11:15:00');

-- Inserir itens para o último pedido (exemplo usando LAST_INSERT_ID no MySQL)
SET @pedido_novo = LAST_INSERT_ID();
INSERT INTO pedidos_itens (pedido_id, produto_id, quantidade)
VALUES (@pedido_novo, 1, 2);


-- 2) Exemplos de UPDATE
-- Ajustar preço de um produto específico
UPDATE produtos
SET preco = 6.75
WHERE nome_produto = 'Café Espresso';

-- Aumentar a quantidade de um item em um pedido
UPDATE pedidos_itens
SET quantidade = quantidade + 1
WHERE pedido_id = 1 AND produto_id = 2;

-- Atualizar preços por categoria (ex.: aumentar 10% na categoria 'Doces')
UPDATE produtos
SET preco = preco * 1.10
WHERE categoria = 'Doces';


-- 3) Exemplos de DELETE
-- Remover um item específico de um pedido
DELETE FROM pedidos_itens
WHERE pedido_id = 2 AND produto_id = 1;

-- Remover produto (cuidado: pode violar FK se existir em pedidos_itens)
-- Recomenda-se verificar antes:
SELECT * FROM pedidos_itens WHERE produto_id = 999;
-- Se não houver referências, então:
DELETE FROM produtos WHERE produto_id = 999;

-- Exemplo de remoção de pedidos antigos (remova com cautela)
DELETE FROM pedidos_itens WHERE pedido_id IN (
	SELECT pedido_id FROM pedidos WHERE data_pedido < '2025-01-01'
);
DELETE FROM pedidos WHERE data_pedido < '2025-01-01';


-- 4) Exemplos de SELECT (consultas)
-- Listar todos os produtos
SELECT * FROM produtos;

-- Listar pedidos com itens (JOIN entre 3 tabelas)
SELECT p.pedido_id,
			 p.nome_cliente,
			 p.data_pedido,
			 pr.produto_id,
			 pr.nome_produto,
			 pi.quantidade,
			 pr.preco,
			 (pi.quantidade * pr.preco) AS item_total
FROM pedidos p
JOIN pedidos_itens pi ON p.pedido_id = pi.pedido_id
JOIN produtos pr ON pr.produto_id = pi.produto_id
ORDER BY p.data_pedido, p.pedido_id;

-- Total por pedido (agregado)
SELECT p.pedido_id,
			 p.nome_cliente,
			 SUM(pi.quantidade * pr.preco) AS total_pedido
FROM pedidos p
JOIN pedidos_itens pi ON p.pedido_id = pi.pedido_id
JOIN produtos pr ON pr.produto_id = pi.produto_id
GROUP BY p.pedido_id, p.nome_cliente
ORDER BY total_pedido DESC;

-- Top produtos vendidos
SELECT pr.produto_id,
			 pr.nome_produto,
			 SUM(pi.quantidade) AS total_vendido
FROM pedidos_itens pi
JOIN produtos pr ON pr.produto_id = pi.produto_id
GROUP BY pr.produto_id, pr.nome_produto
ORDER BY total_vendido DESC
LIMIT 5;


-- 5) Exemplo de transação (MySQL)
START TRANSACTION;
	INSERT INTO pedidos (nome_cliente, data_pedido) VALUES ('Carlos Pereira', NOW());
	SET @pedido_id = LAST_INSERT_ID();
	INSERT INTO pedidos_itens (pedido_id, produto_id, quantidade) VALUES (@pedido_id, 1, 1);
COMMIT;


-- Observações e boas práticas:
-- 1) Sempre verificar com SELECT antes de executar DELETEs em massa.
-- 2) Se estiver usando outro SGBD (SQLite, PostgreSQL), adapte LAST_INSERT_ID() e AUTO_INCREMENT.
-- 3) Para testes locais rápidos, use uma instância MySQL/MariaDB ou um contêiner Docker.

