
SELECT
VERSION() as versao_mysql,
CURRENT_USER() as usuario_atual,
@@hostname as servidor;

USE supremashop_analytics;

SELECT 
COUNT(*) AS total_tabela_e_views
FROM information_schema.tables
WHERE table_schema = 'supremashop_analytics';

SELECT 'pedidos' as tabela, COUNT(*) as total FROM pedidos
UNION ALL
SELECT 'itens_pedidos' as tabela, COUNT(*) as total FROM itens_pedido
UNION ALL
SELECT 'clientes' as tabela, COUNT(*) as total FROM clientes;


