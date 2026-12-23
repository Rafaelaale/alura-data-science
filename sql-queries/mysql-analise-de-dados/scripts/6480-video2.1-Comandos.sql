SELECT MIN(data_pedido) AS primeira_data,
MAX(data_pedido) AS ultima_data,
COUNT(*) AS total_pedidos,
SUM(valor_total) AS  valor_total_registrado
FROM pedidos;

SELECT status, 
COUNT(*) AS total_pedidos,
SUM(valor_total) AS  valor_total_registrado
FROM pedidos
GROUP BY status
ORDER BY SUM(valor_total) DESC;

-- Como os canais de venda se comportam?

SELECT canal_venda,
COUNT(*) AS total_pedidos,
SUM(valor_total) AS  valor_total
FROM pedidos
WHERE status = 'Entregue'
GROUP BY canal_venda
ORDER BY SUM(valor_total) DESC;

-- Quantos clientes aparecem com pelo menos 1 pedido entregue?

SELECT
COUNT(DISTINCT id_cliente) AS clientes_com_pedido
FROM pedidos
WHERE status = 'Entregue';
