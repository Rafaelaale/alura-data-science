
SELECT 'pedidos' as tabela, COUNT(*) as total FROM pedidos
UNION ALL
SELECT 'itens_pedidos' as tabela, COUNT(*) as total FROM itens_pedido
UNION ALL
SELECT 'clientes' as tabela, COUNT(*) as total FROM clientes
UNION ALL
SELECT 'produtos' as tabela, COUNT(*) as total FROM produtos;

SELECT * FROM pedidos ORDER BY data_pedido LIMIT 5;
SELECT * FROM itens_pedido ORDER BY id_pedido LIMIT 5;

--  Cliente <-- Pedido --> Item Pedido --> Produto --> Categoria

SELECT 
p.id_pedido,
p.data_pedido,
p.status,
p.canal_venda,
c.nome,
c.cidade,
c.estado,
p.valor_total
FROM
pedidos p
INNER JOIN clientes c
ON p.id_cliente = c.id_cliente
WHERE p.status = 'Entregue'
ORDER BY p.id_pedido DESC
LIMIT 5;








