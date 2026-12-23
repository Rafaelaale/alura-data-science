SELECT DATABASE() AS schema_atual;

USE supremashop_analytics;

SHOW TABLES;

SELECT
table_name AS tabela,
table_type AS tipo
FROM information_schema.tables
WHERE table_schema = 'supremashop_analytics'
ORDER BY table_type, table_name;

DESCRIBE pedidos;

SELECT 
column_name AS campo,
column_type AS tipo,
is_nullable AS aceita_tuto,
column_key AS chave
FROM information_schema.columns
WHERE table_schema = 'supremashop_analytics' 
AND table_name = 'pedidos'
ORDER BY ordinal_position;

SELECT 
table_name AS tabela,
column_name AS campo,
referenced_table_name as tabela_referenciada,
referenced_column_name AS campo_referenciado
FROM information_schema.key_column_usage
WHERE table_schema = 'supremashop_analytics' 
AND referenced_table_name IS NOT NULL
ORDER BY table_name, column_name




