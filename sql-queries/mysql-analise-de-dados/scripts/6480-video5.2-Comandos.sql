WITH pedidos_entregues AS (
SELECT id_pedido, data_pedido, valor_total, canal_venda FROM pedidos WHERE status = 'Entregue'
)
SELECT * FROM pedidos_entregues LIMIT 10;

WITH pedidos_entregues AS (
SELECT id_pedido, data_pedido, valor_total, canal_venda FROM pedidos WHERE status = 'Entregue'
)
SELECT canal_venda, COUNT(*) as pedidos, SUM(valor_total) as faturamento, AVG(valor_total) as ticket_medio
FROM pedidos_entregues
GROUP BY canal_venda
ORDER BY SUM(valor_total) DESC;

WITH pedidos_entregues AS (
SELECT id_pedido, data_pedido, valor_total, canal_venda FROM pedidos WHERE status = 'Entregue'
),
resumo_canal AS (
SELECT canal_venda, COUNT(*) as pedidos, SUM(valor_total) as faturamento, AVG(valor_total) as ticket_medio
FROM pedidos_entregues
GROUP BY canal_venda
)
SELECT * FROM resumo_canal ORDER BY faturamento DESC;


