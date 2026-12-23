SELECT 
AVG(valor_total) AS ticket_medio_entregue
FROM pedidos
WHERE status = 'Entregue';

SELECT
id_pedido,
data_pedido,
valor_total,
canal_venda
FROM pedidos
WHERE status = 'Entregue'
AND valor_total >  (SELECT 
AVG(valor_total) AS ticket_medio_entregue
FROM pedidos
WHERE status = 'Entregue' );

SELECT canal_venda,
COUNT(*) as pedidos
FROM pedidos
WHERE status = 'Entregue'
GROUP BY canal_venda;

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













