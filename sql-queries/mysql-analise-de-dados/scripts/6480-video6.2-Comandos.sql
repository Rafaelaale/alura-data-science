SELECT 'Tabela' AS origem, COUNT(*) as numero_pedidos
FROM pedidos WHERE status = 'Entregue'
UNION ALL
SELECT 'View' AS origem, SUM(pedidos) AS numero_pedidos
FROM vw_6480_resumo_canal_curso;

SELECT status, COUNT(*) as pedidos
FROM pedidos
GROUP BY status ORDER BY COUNT(*) DESC;

SELECT COUNT(*) AS itens_pedidos,
COUNT(DISTINCT ip.id_pedido) as pedidos_distintos
FROM pedidos p 
INNER JOIN itens_pedido ip 
ON p.id_pedido = ip.id_pedido
WHERE p.status = 'Entregue';



