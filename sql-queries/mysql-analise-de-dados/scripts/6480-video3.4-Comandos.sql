SELECT 
c.estado,
COUNT(*) as pedidos_entregues,
ROUND(SUM(p.valor_total), 2) as Faturamento,
ROUND(AVG(p.valor_total), 2) as ticket_medio,
COUNT(DISTINCT p.id_cliente) as clientes_com_pedidos_entregues,
ROUND(SUM(p.valor_total)/COUNT(DISTINCT p.id_cliente), 2) as receita_media_por_cliente,
MIN(p.valor_total) as menor_pedido,
MAX(p.valor_total) as maior_pedido
FROM pedidos p
INNER JOIN clientes c 
ON p.id_cliente = c.id_cliente
WHERE p.status = 'Entregue'
AND p.valor_total > 100
GROUP BY c.estado
HAVING ROUND(SUM(p.valor_total), 2) > 1500000000;