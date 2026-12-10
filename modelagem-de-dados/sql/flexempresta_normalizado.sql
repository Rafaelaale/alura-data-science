-- =====================================================================
-- FlexEmpresta — Modelo físico NORMALIZADO até a 3FN (MySQL 8)
-- 1FN: telefones em tabela própria e endereço dividido em campos atômicos
-- 2FN: TabelaClienteConta só com a chave composta (sem dependência parcial)
-- 3FN: sem NomeCliente em Empréstimo e sem NomeColaboradorGerente em
--      Departamento (sem dependência transitiva)
--
-- Padrões de nomenclatura (os mesmos do modelo lógico):
--   • Tabelas:            prefixo "Tabela" + entidade  -> TabelaClientes
--   • Atributos comuns:   PascalCase, sufixo da entidade quando o nome se
--                         repete em outras tabelas     -> NomeColaborador
--   • Chaves (PK / FK):   minúsculas com underline     -> id_cliente
-- =====================================================================

DROP DATABASE IF EXISTS flexempresta;
CREATE DATABASE flexempresta CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE flexempresta;

-- ---------------------------------------------------------------------
-- Departamento
-- O gerente (id_colaborador) recebe a FK depois que TabelaColaboradores
-- existir, porque as duas tabelas apontam uma para a outra.
-- ---------------------------------------------------------------------
CREATE TABLE TabelaDepartamento (
    id_departamento         INT           NOT NULL AUTO_INCREMENT,
    NomeDepartamento        VARCHAR(100)  NOT NULL,
    NumeroDepartamento      INT           NOT NULL,
    id_colaborador          INT           NULL,      -- FK: gerente do departamento
    PRIMARY KEY (id_departamento),
    UNIQUE KEY uk_departamento_numero (NumeroDepartamento)
);

-- ---------------------------------------------------------------------
-- Colaboradores
-- Regra: todo colaborador pertence a um departamento.
-- ---------------------------------------------------------------------
CREATE TABLE TabelaColaboradores (
    id_colaborador       INT            NOT NULL AUTO_INCREMENT,
    NomeColaborador      VARCHAR(100)   NOT NULL,
    CPFColaborador       CHAR(11)       NOT NULL,
    TelefoneColaborador  VARCHAR(20),
    Salario              DECIMAL(10,2)  NOT NULL,
    EmailColaborador     VARCHAR(100),
    Cargo                VARCHAR(50)    NOT NULL,
    id_departamento      INT            NOT NULL,    -- FK: departamento onde trabalha
    PRIMARY KEY (id_colaborador),
    UNIQUE KEY uk_colaborador_cpf (CPFColaborador),
    CONSTRAINT fk_colaborador_departamento
        FOREIGN KEY (id_departamento) REFERENCES TabelaDepartamento (id_departamento)
);

-- Relacionamento "Gerencia / Gerenciado": um colaborador gerencia o departamento
ALTER TABLE TabelaDepartamento
    ADD CONSTRAINT fk_departamento_gerente
        FOREIGN KEY (id_colaborador) REFERENCES TabelaColaboradores (id_colaborador);

-- ---------------------------------------------------------------------
-- Clientes
-- Regra: todo cliente é gerenciado por um colaborador.
-- ---------------------------------------------------------------------
CREATE TABLE TabelaClientes (
    id_cliente        INT           NOT NULL AUTO_INCREMENT,
    Nome              VARCHAR(100)  NOT NULL,
    CPF               CHAR(11)      NOT NULL,
    Email             VARCHAR(100)  NOT NULL,
    DataNascimento    DATE          NOT NULL,
    Rua               VARCHAR(150)  NOT NULL,
    Bairro            VARCHAR(80)   NOT NULL,
    Cidade            VARCHAR(80)   NOT NULL,
    Estado            CHAR(2)       NOT NULL,
    CEP               CHAR(8)       NOT NULL,
    id_colaborador    INT           NOT NULL,        -- FK: colaborador que gerencia
    PRIMARY KEY (id_cliente),
    UNIQUE KEY uk_cliente_cpf (CPF),
    CONSTRAINT fk_cliente_colaborador
        FOREIGN KEY (id_colaborador) REFERENCES TabelaColaboradores (id_colaborador)
);

-- ---------------------------------------------------------------------
-- Telefones (1FN) — Cliente (1,1) Possui / Pertence (2,n) Telefone
-- ---------------------------------------------------------------------
CREATE TABLE TabelaTelefones (
    id_telefone  INT          NOT NULL AUTO_INCREMENT,
    Telefone     VARCHAR(20)  NOT NULL,
    id_cliente   INT          NOT NULL,              -- FK
    PRIMARY KEY (id_telefone),
    UNIQUE KEY uk_telefone_cliente (id_cliente, Telefone),
    CONSTRAINT fk_telefone_cliente
        FOREIGN KEY (id_cliente) REFERENCES TabelaClientes (id_cliente)
);

-- ---------------------------------------------------------------------
-- Score de crédito  — Cliente (1,1) Conter / Pertence (1,n) Score
-- ---------------------------------------------------------------------
CREATE TABLE TabelaScoreCredito (
    id_score       INT           NOT NULL AUTO_INCREMENT,
    DataConsulta   DATE          NOT NULL,
    Fonte          VARCHAR(50)   NOT NULL,
    Pontuacao      INT           NOT NULL,
    Justificativa  VARCHAR(255),
    id_cliente     INT           NOT NULL,           -- FK
    PRIMARY KEY (id_score),
    CONSTRAINT fk_score_cliente
        FOREIGN KEY (id_cliente) REFERENCES TabelaClientes (id_cliente),
    CONSTRAINT ck_score_pontuacao CHECK (Pontuacao BETWEEN 0 AND 1000)
);

-- ---------------------------------------------------------------------
-- Conta
-- ---------------------------------------------------------------------
CREATE TABLE TabelaConta (
    id_conta      INT            NOT NULL AUTO_INCREMENT,
    NumeroConta   VARCHAR(20)    NOT NULL,
    TipoConta     VARCHAR(30)    NOT NULL,
    Saldo         DECIMAL(12,2)  NOT NULL DEFAULT 0,
    DataAbertura  DATE           NOT NULL,
    PRIMARY KEY (id_conta),
    UNIQUE KEY uk_conta_numero (NumeroConta)
);

-- ---------------------------------------------------------------------
-- ClienteConta (entidade associativa, N:N — contas podem ser conjuntas)
-- PK composta, e cada parte da PK também é FK. (2FN: só as chaves)
-- ---------------------------------------------------------------------
CREATE TABLE TabelaClienteConta (
    id_conta    INT  NOT NULL,                       -- PK + FK
    id_cliente  INT  NOT NULL,                       -- PK + FK
    PRIMARY KEY (id_conta, id_cliente),
    CONSTRAINT fk_clienteconta_cliente
        FOREIGN KEY (id_cliente) REFERENCES TabelaClientes (id_cliente),
    CONSTRAINT fk_clienteconta_conta
        FOREIGN KEY (id_conta) REFERENCES TabelaConta (id_conta)
);

-- ---------------------------------------------------------------------
-- Empréstimo  — Cliente (1,1) Fazer / Feito (0,n) Empréstimo
-- ---------------------------------------------------------------------
CREATE TABLE TabelaEmprestimo (
    id_emprestimo  INT            NOT NULL AUTO_INCREMENT,
    Prazo          INT            NOT NULL,          -- em meses
    DataInicio     DATE           NOT NULL,
    Tipo           VARCHAR(30)    NOT NULL,          -- pessoal, consignado, com garantia
    Valor          DECIMAL(12,2)  NOT NULL,
    Status         VARCHAR(20)    NOT NULL,
    id_cliente     INT            NOT NULL,          -- FK
    PRIMARY KEY (id_emprestimo),
    CONSTRAINT fk_emprestimo_cliente
        FOREIGN KEY (id_cliente) REFERENCES TabelaClientes (id_cliente),
    CONSTRAINT ck_emprestimo_valor CHECK (Valor > 0)
);

-- ---------------------------------------------------------------------
-- Pagamentos  — Empréstimo (1,1) Conter / Contido (0,n) Pagamento
-- ---------------------------------------------------------------------
CREATE TABLE TabelaPagamentos (
    id_pagamento   INT            NOT NULL AUTO_INCREMENT,
    DataPagamento  DATE           NOT NULL,
    Status         VARCHAR(20)    NOT NULL,
    Valor          DECIMAL(12,2)  NOT NULL,
    id_emprestimo  INT            NOT NULL,          -- FK
    PRIMARY KEY (id_pagamento),
    CONSTRAINT fk_pagamento_emprestimo
        FOREIGN KEY (id_emprestimo) REFERENCES TabelaEmprestimo (id_emprestimo)
);

-- =====================================================================
-- Dados de exemplo (amostra fictícia, como a planilha usada no curso)
-- =====================================================================
INSERT INTO TabelaDepartamento (NomeDepartamento, NumeroDepartamento)
VALUES ('Vendas', 10);

INSERT INTO TabelaColaboradores
    (NomeColaborador, CPFColaborador, TelefoneColaborador, Salario, EmailColaborador, Cargo, id_departamento)
VALUES
    ('Pedro Almeida', '11122233344', '71999990001', 6500.00, 'pedro@flexempresta.com', 'Gerente',  1),
    ('Juliana Costa', '55566677788', '71999990002', 3800.00, 'juliana@flexempresta.com', 'Vendedora', 1);

UPDATE TabelaDepartamento SET id_colaborador = 1 WHERE id_departamento = 1;

INSERT INTO TabelaClientes
    (Nome, CPF, Email, DataNascimento, Rua, Bairro, Cidade, Estado, CEP, id_colaborador)
VALUES
    ('Luisa Mello', '12345678901', 'luisa@email.com',  '1990-05-12', 'Rua A, 10',   'Centro', 'Salvador', 'BA', '40000000', 1),
    ('Marcos Lima', '98765432100', 'marcos@email.com', '1985-11-03', 'Av. B, 200', 'Pituba', 'Salvador', 'BA', '41800000', 2);

-- Mínimo de 2 telefones por cliente
INSERT INTO TabelaTelefones (Telefone, id_cliente)
VALUES ('71988880001', 1), ('71988880002', 1),
       ('71977770001', 2), ('71977770002', 2);

INSERT INTO TabelaScoreCredito (DataConsulta, Fonte, Pontuacao, Justificativa, id_cliente)
VALUES ('2024-01-10', 'Serasa', 720, 'Bom histórico de pagamentos', 1),
       ('2024-01-15', 'SPC',    540, 'Uma pendência em aberto',     2);

INSERT INTO TabelaConta (NumeroConta, TipoConta, Saldo, DataAbertura)
VALUES ('0001-1', 'Corrente', 2500.00, '2024-01-10'),
       ('0002-2', 'Poupança', 8000.00, '2024-01-15');

-- Conta 2 é conjunta (Luisa e Marcos)
INSERT INTO TabelaClienteConta (id_conta, id_cliente)
VALUES (1, 1), (2, 1), (2, 2);

INSERT INTO TabelaEmprestimo (Prazo, DataInicio, Tipo, Valor, Status, id_cliente)
VALUES (12, '2024-02-01', 'Pessoal',    6000.00, 'Ativo', 1),
       (24, '2024-03-01', 'Consignado', 12000.00, 'Ativo', 2);

INSERT INTO TabelaPagamentos (DataPagamento, Status, Valor, id_emprestimo)
VALUES ('2024-03-01', 'Pago',     500.00, 1),
       ('2024-04-01', 'Pago',     500.00, 1),
       ('2024-04-01', 'Pendente', 500.00, 2);

-- =====================================================================
-- Consultas de exemplo: os IDs ligam as tabelas
-- =====================================================================

-- Quem gerencia cada cliente?
SELECT c.Nome AS Cliente, col.NomeColaborador AS Gerente
FROM TabelaClientes c
JOIN TabelaColaboradores col ON col.id_colaborador = c.id_colaborador;

-- Total pago por empréstimo
SELECT e.id_emprestimo, cl.Nome AS Cliente, e.Valor,
       COALESCE(SUM(CASE WHEN p.Status = 'Pago' THEN p.Valor END), 0) AS TotalPago
FROM TabelaEmprestimo e
JOIN TabelaClientes cl ON cl.id_cliente = e.id_cliente
LEFT JOIN TabelaPagamentos p ON p.id_emprestimo = e.id_emprestimo
GROUP BY e.id_emprestimo, cl.Nome, e.Valor;

-- Telefones de cada cliente (1FN)
SELECT c.Nome, t.Telefone
FROM TabelaClientes c
JOIN TabelaTelefones t ON t.id_cliente = c.id_cliente
ORDER BY c.Nome;

-- Gerente de cada departamento (3FN: o nome vem por JOIN, não fica repetido)
SELECT d.NomeDepartamento, col.NomeColaborador AS Gerente
FROM TabelaDepartamento d
JOIN TabelaColaboradores col ON col.id_colaborador = d.id_colaborador;

-- Titulares de cada conta (mostra a conta conjunta)
SELECT ct.NumeroConta, ct.TipoConta, cl.Nome AS Titular
FROM TabelaConta ct
JOIN TabelaClienteConta cc ON cc.id_conta = ct.id_conta
JOIN TabelaClientes cl     ON cl.id_cliente = cc.id_cliente
ORDER BY ct.NumeroConta;
