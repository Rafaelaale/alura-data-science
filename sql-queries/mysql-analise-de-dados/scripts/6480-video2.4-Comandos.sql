
-- Investigar a evolução mensal das vendas entregues

SELECT DATE_FORMAT(data_pedido, '%Y-%m') as mes,
COUNT(*) as total_pedidos,
SUM(valor_total) as faturamento
FROM pedidos
WHERE status = 'Entregue'
GROUP BY DATE_FORMAT(data_pedido, '%Y-%m')
ORDER BY DATE_FORMAT(data_pedido, '%Y-%m')
LIMIT 12;

-- Comparação entre canais de vendas para pedidos entregues em 2025 com o ticket médio.

SELECT canal_venda,
COUNT(*) as total_pedidos,
SUM(valor_total) as faturamento,
AVG(valor_total) as ticket_medio
FROM pedidos
WHERE status = 'Entregue'
AND DATE_FORMAT(data_pedido, '%Y') = 2025
GROUP BY canal_venda
ORDER BY SUM(valor_total);


