
SELECT 
p.id_pedido,
p.data_pedido,
p.id_cliente,
p.valor_total,
ip.id_produto,
ip.quantidade,
ip.valor_unitario
FROM pedidos p
INNER JOIN itens_pedido ip
ON p.id_pedido = ip.id_pedido
WHERE p.status = 'Entregue'
AND p.valor_total > 100
ORDER BY id_pedido;

SELECT 
canal_venda,
COUNT(*) as pedidos_entregues,
ROUND(SUM(valor_total), 2) as Faturamento
FROM pedidos
WHERE status = 'Entregue'
AND valor_total > 100
GROUP BY canal_venda;

-- 168835

SELECT 
p.canal_venda,
COUNT(*) as pedidos_entregues,
ROUND(SUM(p.valor_total), 2) as Faturamento
FROM pedidos p
INNER JOIN itens_pedido ip
ON p.id_pedido = ip.id_pedido
WHERE p.status = 'Entregue'
AND p.valor_total > 100
GROUP BY p.canal_venda;

-- 506150
-- 85617877529.86 (juntando pedidos com itens)
-- 20787847382.42 (somente por pedidos)

-- 20787850013.23

SELECT 
p.canal_venda,
COUNT(*) as pedidos_entregues,
ROUND(SUM(ip.valor_unitario * ip.quantidade), 2) as Faturamento
FROM pedidos p
INNER JOIN itens_pedido ip
ON p.id_pedido = ip.id_pedido
WHERE p.status = 'Entregue'
AND p.valor_total > 100
GROUP BY p.canal_venda;


