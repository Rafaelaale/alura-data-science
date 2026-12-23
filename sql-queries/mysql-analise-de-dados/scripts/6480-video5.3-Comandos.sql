SELECT canal_venda,
COUNT(*) as pedidos
FROM pedidos
WHERE status = 'Entregue'
GROUP BY canal_venda
HAVING COUNT(*) > (SELECT AVG(qtd) FROM (
SELECT COUNT(*) as qtd
FROM pedidos
WHERE status = 'Entregue'
GROUP BY canal_venda) as resumo );

WITH resumo_canal AS (
SELECT canal_venda, COUNT(*) as pedidos
FROM pedidos
WHERE status = 'Entregue'
GROUP BY canal_venda),
media_canais AS (
SELECT AVG(pedidos) as pedido_medio
FROM resumo_canal
),
resumo_media_canais AS (
SELECT rc.canal_venda, rc.pedidos, mc.pedido_medio
FROM resumo_canal rc
CROSS JOIN media_canais mc
)
SELECT canal_venda, pedidos FROM resumo_media_canais
WHERE pedidos > pedido_medio;






