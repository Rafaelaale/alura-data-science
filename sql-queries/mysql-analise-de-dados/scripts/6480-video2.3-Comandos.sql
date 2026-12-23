
SELECT status,
COUNT(*) as total
FROM pedidos
GROUP BY status
ORDER BY COUNT(*) DESC;

-- Em 2025 qual canal gerou mais faturamento em pedidos entregues?

SELECT canal_venda,
COUNT(*) as total_pedidos,
SUM(valor_total) as faturamento
FROM pedidos
WHERE
status = 'Entregue'
-- AND DATE_FORMAT (data_pedido, '%Y') = 2025
AND data_pedido >= '2025-01-01' AND data_pedido <= '2025-12-31'
GROUP BY canal_venda
ORDER BY SUM(valor_total) DESC;

SELECT DISTINCT status, DATE_FORMAT (data_pedido, '%Y') as ano FROM pedidos;

SELECT MIN(data_pedido) AS primeira_data,
MAX(data_pedido) AS ultima_data,
COUNT(*) AS total_pedidos,
SUM(valor_total) AS  valor_total_registrado
FROM pedidos;

SELECT id_pedido,
data_pedido,
status,
canal_venda,
valor_total
FROM pedidos
WHERE
status = 'Entregue'
AND canal_venda = 'Aplicativo'
-- AND DATE_FORMAT (data_pedido, '%Y') = 2025
-- AND data_pedido >= '2025-01-01' AND data_pedido <= '2025-12-31'
AND data_pedido BETWEEN '2025-01-01' AND '2025-12-31'
ORDER BY valor_total DESC;


