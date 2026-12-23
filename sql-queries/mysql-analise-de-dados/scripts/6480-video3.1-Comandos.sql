
SELECT COUNT(*) as pedidos_entregues,
ROUND(SUM(valor_total), 2) as Faturamento,
ROUND(AVG(valor_total), 2) as ticket_medio,
COUNT(DISTINCT id_cliente) as clientes_com_pedidos_entregues,
ROUND(SUM(valor_total)/COUNT(DISTINCT id_cliente), 2) as receita_media_por_cliente
FROM pedidos
WHERE status = 'Entregue';