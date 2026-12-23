SELECT 
pr.nome_produto as produto,
COUNT(*) as pedidos_entregues,
ROUND(SUM(ip.valor_unitario * ip.quantidade), 2) as Faturamento
FROM pedidos p
INNER JOIN itens_pedido ip
ON p.id_pedido = ip.id_pedido
INNER JOIN produtos pr
ON ip.id_produto = pr.id_produto
WHERE p.status = 'Entregue'
AND p.valor_total > 100
GROUP BY pr.nome_produto;

SELECT 
cat.nome_categoria as categoria,
COUNT(*) as pedidos_entregues,
ROUND(SUM(ip.valor_unitario * ip.quantidade), 2) as Faturamento
FROM pedidos p
INNER JOIN itens_pedido ip
ON p.id_pedido = ip.id_pedido
INNER JOIN produtos pr
ON ip.id_produto = pr.id_produto
INNER JOIN categorias cat 
ON pr.id_categoria = cat.id_categoria
WHERE p.status = 'Entregue'
AND p.valor_total > 100
GROUP BY cat.nome_categoria;

