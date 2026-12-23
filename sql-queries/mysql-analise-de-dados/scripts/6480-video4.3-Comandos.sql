
SELECT
c.id_cliente,
c.nome,
c.estado,
p.id_pedido,
p.data_pedido
FROM clientes c LEFT JOIN pedidos p
ON c.id_cliente = p.id_cliente
WHERE p.id_pedido IS NULL;

SELECT
count(*) as clientes_sem_pedido
FROM clientes c LEFT JOIN pedidos p
ON c.id_cliente = p.id_cliente
WHERE p.id_pedido IS NULL;

SELECT 
pr.id_produto,
pr.nome_produto,
ip.id_item
FROM produtos pr
LEFT JOIN itens_pedido ip
ON pr.id_produto = ip.id_produto
WHERE ip.id_item IS NULL;






