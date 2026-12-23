SELECT DATABASE() as banco_atual;
SHOW TABLES LIKE 'pedidos';
DESCRIBE pedidos;

-- Qual canal teve mais pedidos entregues e maior faturamento?

SELECT 
canal_venda,
COUNT(*) as total_pedidos,
SUM(valor_total) as faturamento
FROM pedidos
WHERE status = 'Entregue'
GROUP BY canal_venda
ORDER BY SUM(valor_total) DESC;

-- Como as vendas evoluiram mês a mês.

DESCRIBE pedidos;

SELECT 
DATE_FORMAT(data_pedido, '%Y-%m') as mes,
COUNT(*) as total_pedidos,
SUM(valor_total) as faturamento
FROM pedidos
WHERE status = 'Entregue'
GROUP BY DATE_FORMAT(data_pedido, '%Y-%m')
ORDER BY DATE_FORMAT(data_pedido, '%Y-%m');

