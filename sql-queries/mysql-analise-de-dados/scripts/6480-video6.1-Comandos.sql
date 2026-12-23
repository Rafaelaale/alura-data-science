
SELECT canal_venda, COUNT(*) as pedidos, SUM(valor_total) as faturamento, AVG(valor_total) as ticket_medio
FROM pedidos
WHERE status = 'Entregue'
GROUP BY canal_venda;

CREATE OR REPLACE VIEW vw_6480_resumo_canal_curso
AS SELECT canal_venda, COUNT(*) as pedidos,
 SUM(valor_total) as faturamento, AVG(valor_total) as ticket_medio
FROM pedidos
WHERE status = 'Entregue'
GROUP BY canal_venda;

SELECT * FROM vw_6480_resumo_canal_curso
ORDER BY faturamento DESC;

SELECT canal_venda, pedidos, faturamento FROM vw_6480_resumo_canal_curso
WHERE faturamento > 1500000000
ORDER BY faturamento DESC;

