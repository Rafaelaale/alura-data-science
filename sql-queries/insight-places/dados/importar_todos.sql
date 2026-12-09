USE insight_places;

SOURCE 1-enderecos.sql;
SOURCE 2-clientes.sql;
SOURCE 3-proprietarios.sql;
SOURCE 4-hospedagens.sql;
SOURCE 5-alugueis.sql;
SOURCE 6-avaliacoes.sql;

SELECT 'enderecos' AS tabela, COUNT(*) AS registros FROM enderecos
UNION ALL
SELECT 'clientes', COUNT(*) FROM clientes
UNION ALL
SELECT 'proprietarios', COUNT(*) FROM proprietarios
UNION ALL
SELECT 'hospedagens', COUNT(*) FROM hospedagens
UNION ALL
SELECT 'alugueis', COUNT(*) FROM alugueis
UNION ALL
SELECT 'avaliacoes', COUNT(*) FROM avaliacoes;
