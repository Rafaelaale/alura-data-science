-- Aula 1: Apresentando o curso e a abordagem analitica (Suprema Shop)
-- A base supremashop_analytics sera criada nas proximas aulas.

-- Pergunta de negocio: quais tabelas existem na base?
USE supremashop_analytics;
SHOW TABLES;

-- Pedidos: cliente, data, valor total, status e canal de venda
SELECT * FROM pedidos;

-- Produtos: o que a empresa vende
SELECT * FROM produtos;

-- Itens de pedido: liga pedidos e produtos pelo identificador do produto
SELECT * FROM itens_pedido;
