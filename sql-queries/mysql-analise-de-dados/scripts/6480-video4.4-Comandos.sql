
-- Quais combinações de categorias e estados geram mais faturamento em pedidos entregues?

-- categoria >>> produto >>>> item pedido >>> pedido >>> cliente

SELECT
cat.nome_categoria as categoria,
c.estado,
COUNT(DISTINCT p.id_pedido) as numero_pedidos,
SUM(ip.quantidade * ip.valor_unitario) as faturamento
FROM pedidos p
INNER JOIN clientes c
ON p.id_cliente = c.id_cliente
INNER JOIN itens_pedido ip
ON p.id_pedido = ip.id_pedido
INNER JOIN produtos pr
ON pr.id_produto = ip.id_produto
INNER JOIN categorias cat
ON cat.id_categoria = pr.id_categoria
WHERE p.status = 'Entregue'
GROUP BY cat.nome_categoria, c.estado
ORDER BY SUM(ip.quantidade * ip.valor_unitario) DESC;
