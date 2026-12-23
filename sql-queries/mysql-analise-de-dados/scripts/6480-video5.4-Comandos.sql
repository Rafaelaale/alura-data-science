
-- Como esta o faturamento de pedidos entregues em 2026 por estado e canal de venda?

WITH pedidos_tempo AS (
SELECT id_pedido, id_cliente, valor_total, canal_venda FROM pedidos WHERE status = 'Entregue'
AND data_pedido BETWEEN '2025-01-01' and '2025-12-31'
),
pedidos_com_cliente AS (
SELECT 
pt.id_pedido, pt.valor_total, pt.canal_venda, c.estado
FROM pedidos_tempo pt
INNER JOIN clientes c
ON pt.id_cliente = c.id_cliente
)
SELECT estado, canal_venda, COUNT(*) as pedidos, SUM(valor_total) as faturamento FROM pedidos_com_cliente
GROUP BY estado, canal_venda
ORDER BY SUM(valor_total) DESC;