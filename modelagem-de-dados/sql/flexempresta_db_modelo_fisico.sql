-- =====================================================================
-- FlexEmpresta — banco flexempresta_db (modelo físico, MySQL 8)
-- Tipos, tamanhos e restrições iguais ao diagrama "FlexEmpresta - Modelo Fisico"
-- 10 linhas de dados fictícios por tabela
-- =====================================================================
DROP DATABASE IF EXISTS flexempresta_db;
CREATE DATABASE flexempresta_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE flexempresta_db;

CREATE TABLE tabeladepartamento (
    id_departamento     VARCHAR(20) NOT NULL,
    NomeDepartamento    VARCHAR(50) NOT NULL,   -- regra: mínimo 2 colaboradores (validar na aplicação)
    NumeroDepartamento  INTEGER     NOT NULL,
    id_colaborador      VARCHAR(20) NULL,       -- gerente (FK adicionada depois)
    PRIMARY KEY (id_departamento)
);

CREATE TABLE tabelacolaboradores (
    id_colaborador       VARCHAR(20)   NOT NULL,
    NomeColaborador      VARCHAR(50)   NOT NULL,
    CPFColaborador       VARCHAR(11)   NOT NULL,
    TelefoneColaborador  VARCHAR(11)   NOT NULL,
    Salario              DECIMAL(10,2) NOT NULL,
    EmailColaborador     VARCHAR(50)   NOT NULL,
    Cargo                VARCHAR(50)   NOT NULL,
    id_departamento      VARCHAR(20)   NOT NULL,
    PRIMARY KEY (id_colaborador),
    FOREIGN KEY (id_departamento) REFERENCES tabeladepartamento (id_departamento)
);

ALTER TABLE tabeladepartamento
    ADD FOREIGN KEY (id_colaborador) REFERENCES tabelacolaboradores (id_colaborador);

CREATE TABLE tabelaclientes (
    id_cliente      VARCHAR(20) NOT NULL,
    DataNascimento  DATE        NOT NULL,       -- CHECK (idade >= 18): trigger abaixo
    CPF             VARCHAR(11) NOT NULL,
    Nome            VARCHAR(50) NOT NULL,
    Email           VARCHAR(50) NOT NULL,
    Rua             VARCHAR(50) NOT NULL,
    Bairro          VARCHAR(50) NOT NULL,
    Cidade          VARCHAR(50) NOT NULL,
    Estado          CHAR(2)     NOT NULL,
    CEP             CHAR(8)     NOT NULL,
    id_colaborador  VARCHAR(20) NOT NULL,
    PRIMARY KEY (id_cliente),
    FOREIGN KEY (id_colaborador) REFERENCES tabelacolaboradores (id_colaborador)
);

-- MySQL não aceita CURDATE() dentro de CHECK, então a regra de idade vira trigger
DELIMITER //
CREATE TRIGGER trg_cliente_maior_idade BEFORE INSERT ON tabelaclientes
FOR EACH ROW
BEGIN
    IF TIMESTAMPDIFF(YEAR, NEW.DataNascimento, CURDATE()) < 18 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Cliente precisa ter 18 anos ou mais';
    END IF;
END//
DELIMITER ;

CREATE TABLE tabelatelefones (
    id_telefone  VARCHAR(20) NOT NULL,
    Telefone     VARCHAR(11) NOT NULL,          -- regra: mínimo 2 por cliente
    id_cliente   VARCHAR(20) NOT NULL,
    PRIMARY KEY (id_telefone),
    FOREIGN KEY (id_cliente) REFERENCES tabelaclientes (id_cliente)
);

CREATE TABLE tabelascorecredito (
    id_score       VARCHAR(20)  NOT NULL,
    DataConsulta   DATE         NOT NULL,
    Fonte          VARCHAR(50)  NOT NULL,
    Pontuacao      INTEGER      NOT NULL,
    Justificativa  VARCHAR(100) NOT NULL,
    id_cliente     VARCHAR(20)  NOT NULL,
    PRIMARY KEY (id_score),
    FOREIGN KEY (id_cliente) REFERENCES tabelaclientes (id_cliente)
);

CREATE TABLE tabelaconta (
    id_conta      VARCHAR(20)   NOT NULL,
    NumeroConta   VARCHAR(20)   NOT NULL,
    TipoConta     VARCHAR(50)   NOT NULL,
    Saldo         DECIMAL(12,2) NOT NULL,
    DataAbertura  DATE          NOT NULL,
    PRIMARY KEY (id_conta)
);

CREATE TABLE tabelaclienteconta (
    id_conta    VARCHAR(20) NOT NULL,
    id_cliente  VARCHAR(20) NOT NULL,
    PRIMARY KEY (id_conta, id_cliente),
    FOREIGN KEY (id_conta)   REFERENCES tabelaconta (id_conta),
    FOREIGN KEY (id_cliente) REFERENCES tabelaclientes (id_cliente)
);

CREATE TABLE tabelaemprestimo (
    id_emprestimo  VARCHAR(20)   NOT NULL,
    Status         BOOLEAN       NOT NULL,       -- 1 = ativo, 0 = inativo
    Prazo          INTEGER       NOT NULL,
    DataInicio     DATE          NOT NULL,
    Tipo           VARCHAR(50)   NOT NULL,
    Valor          DECIMAL(12,2) NOT NULL,
    id_cliente     VARCHAR(20)   NOT NULL,
    PRIMARY KEY (id_emprestimo),
    FOREIGN KEY (id_cliente) REFERENCES tabelaclientes (id_cliente)
);

CREATE TABLE tabelapagamentos (
    id_pagamento   VARCHAR(20)   NOT NULL,
    DataPagamento  DATE          NOT NULL,
    Status         VARCHAR(20)   NOT NULL,       -- pago, atrasado, a vencer...
    Valor          DECIMAL(12,2) NOT NULL,
    id_emprestimo  VARCHAR(20)   NOT NULL,
    PRIMARY KEY (id_pagamento),
    FOREIGN KEY (id_emprestimo) REFERENCES tabelaemprestimo (id_emprestimo)
);

-- =====================================================================
-- Dados fictícios (10 linhas por tabela)
-- =====================================================================
INSERT INTO tabeladepartamento (id_departamento, NomeDepartamento, NumeroDepartamento) VALUES
    ('D001', 'Vendas', 10),
    ('D002', 'Marketing', 20),
    ('D003', 'Financeiro', 30),
    ('D004', 'Crédito', 40),
    ('D005', 'Cobrança', 50),
    ('D006', 'Atendimento', 60),
    ('D007', 'TI', 70),
    ('D008', 'RH', 80),
    ('D009', 'Jurídico', 90),
    ('D010', 'Operações', 100);

INSERT INTO tabelacolaboradores (id_colaborador, NomeColaborador, CPFColaborador, TelefoneColaborador, Salario, EmailColaborador, Cargo, id_departamento) VALUES
    ('C001', 'Pedro Almeida', '11111111111', '71999990001', 5000.0, 'pedro@flexempresta.com', 'Gerente', 'D001'),
    ('C002', 'Roberta Santos', '22222222222', '71999990002', 2500.0, 'roberta@flexempresta.com', 'Vendedor(a)', 'D001'),
    ('C003', 'Ana Silva', '33333333333', '71999990003', 2500.0, 'ana@flexempresta.com', 'Vendedor(a)', 'D002'),
    ('C004', 'Marcos Lima', '44444444444', '71999990004', 5000.0, 'marcos@flexempresta.com', 'Gerente', 'D002'),
    ('C005', 'Juliana Costa', '55555555555', '71999990005', 2500.0, 'juliana@flexempresta.com', 'Vendedor(a)', 'D003'),
    ('C006', 'Ricardo Gomes', '66666666666', '71999990006', 2500.0, 'ricardo@flexempresta.com', 'Vendedor(a)', 'D003'),
    ('C007', 'Fernanda Ramos', '77777777777', '71999990007', 5000.0, 'fernanda@flexempresta.com', 'Gerente', 'D004'),
    ('C008', 'Lucas Martins', '88888888888', '71999990008', 2500.0, 'lucas@flexempresta.com', 'Vendedor(a)', 'D004'),
    ('C009', 'Patrícia Reis', '99999999999', '71999990009', 2500.0, 'patrícia@flexempresta.com', 'Vendedor(a)', 'D005'),
    ('C010', 'Thiago Barros', '10101010101', '71999990010', 5000.0, 'thiago@flexempresta.com', 'Gerente', 'D005');

UPDATE tabeladepartamento SET id_colaborador = CONCAT('C', LPAD(CAST(SUBSTRING(id_departamento,2) AS UNSIGNED),3,'0'));

INSERT INTO tabelaclientes (id_cliente, DataNascimento, CPF, Nome, Email, Rua, Bairro, Cidade, Estado, CEP, id_colaborador) VALUES
    ('CL001', '1977-01-04', '01010101011', 'Alice Silva', 'alice.silva@example.com', 'Rua A', 'Bairro 1', 'Cidade 1', 'SP', '40001111', 'C001'),
    ('CL002', '1979-02-07', '02020202022', 'Bruno Souza', 'bruno.souza@example.com', 'Rua B', 'Bairro 2', 'Cidade 2', 'RJ', '40002222', 'C002'),
    ('CL003', '1981-03-10', '03030303033', 'Carla Lima', 'carla.lima@example.com', 'Rua C', 'Bairro 3', 'Cidade 3', 'MG', '40003333', 'C003'),
    ('CL004', '1983-04-13', '04040404044', 'Daniel Alves', 'daniel.alves@example.com', 'Rua D', 'Bairro 4', 'Cidade 4', 'RS', '40004444', 'C004'),
    ('CL005', '1985-05-16', '05050505055', 'Elisa Costa', 'elisa.costa@example.com', 'Rua E', 'Bairro 5', 'Cidade 5', 'BA', '40005555', 'C005'),
    ('CL006', '1987-06-19', '06060606066', 'Felipe Rocha', 'felipe.rocha@example.com', 'Rua F', 'Bairro 6', 'Cidade 6', 'PR', '40006666', 'C006'),
    ('CL007', '1989-07-22', '07070707077', 'Gabriela Dias', 'gabriela.dias@example.com', 'Rua G', 'Bairro 7', 'Cidade 7', 'PE', '40007777', 'C007'),
    ('CL008', '1991-08-25', '08080808088', 'Henrique Melo', 'henrique.melo@example.com', 'Rua H', 'Bairro 8', 'Cidade 8', 'CE', '40008888', 'C008'),
    ('CL009', '1993-09-28', '09090909099', 'Isabela Nunes', 'isabela.nunes@example.com', 'Rua I', 'Bairro 9', 'Cidade 9', 'SC', '40009999', 'C009'),
    ('CL010', '1995-10-03', '10101010100', 'João Pereira', 'joao.pereira@example.com', 'Rua J', 'Bairro 10', 'Cidade 10', 'GO', '40011110', 'C010');

INSERT INTO tabelatelefones (id_telefone, Telefone, id_cliente) VALUES
    ('T001', '71988800001', 'CL001'),
    ('T002', '71988800002', 'CL001'),
    ('T003', '71988800003', 'CL002'),
    ('T004', '71988800004', 'CL002'),
    ('T005', '71988800005', 'CL003'),
    ('T006', '71988800006', 'CL003'),
    ('T007', '71988800007', 'CL004'),
    ('T008', '71988800008', 'CL004'),
    ('T009', '71988800009', 'CL005'),
    ('T010', '71988800010', 'CL005'),
    ('T011', '71988800011', 'CL006'),
    ('T012', '71988800012', 'CL006'),
    ('T013', '71988800013', 'CL007'),
    ('T014', '71988800014', 'CL007'),
    ('T015', '71988800015', 'CL008'),
    ('T016', '71988800016', 'CL008'),
    ('T017', '71988800017', 'CL009'),
    ('T018', '71988800018', 'CL009'),
    ('T019', '71988800019', 'CL010'),
    ('T020', '71988800020', 'CL010');

INSERT INTO tabelascorecredito (id_score, DataConsulta, Fonte, Pontuacao, Justificativa, id_cliente) VALUES
    ('S001', '2024-01-10', 'SPC', 731, 'Consulta no cadastro', 'CL001'),
    ('S002', '2024-02-10', 'Boa Vista', 554, 'Consulta no cadastro', 'CL002'),
    ('S003', '2024-03-10', 'Serasa', 804, 'Consulta no cadastro', 'CL003'),
    ('S004', '2024-04-10', 'SPC', 449, 'Consulta no cadastro', 'CL004'),
    ('S005', '2024-05-10', 'Boa Vista', 474, 'Consulta no cadastro', 'CL005'),
    ('S006', '2024-06-10', 'Serasa', 948, 'Consulta no cadastro', 'CL006'),
    ('S007', '2024-07-10', 'SPC', 496, 'Consulta no cadastro', 'CL007'),
    ('S008', '2024-08-10', 'Boa Vista', 774, 'Consulta no cadastro', 'CL008'),
    ('S009', '2024-09-10', 'Serasa', 459, 'Consulta no cadastro', 'CL009'),
    ('S010', '2024-10-10', 'SPC', 919, 'Consulta no cadastro', 'CL010');

INSERT INTO tabelaconta (id_conta, NumeroConta, TipoConta, Saldo, DataAbertura) VALUES
    ('CT001', '0001-1', 'Corrente', 4372.49, '2024-01-15'),
    ('CT002', '0002-2', 'Poupança', 1810.35, '2024-02-15'),
    ('CT003', '0003-3', 'Corrente', 8421.63, '2024-03-15'),
    ('CT004', '0004-4', 'Poupança', 4889.19, '2024-04-15'),
    ('CT005', '0005-5', 'Corrente', 11065.84, '2024-05-15'),
    ('CT006', '0006-6', 'Poupança', 1276.3, '2024-06-15'),
    ('CT007', '0007-7', 'Corrente', 11352.53, '2024-07-15'),
    ('CT008', '0008-8', 'Poupança', 18954.25, '2024-08-15'),
    ('CT009', '0009-0', 'Corrente', 12649.46, '2024-09-15'),
    ('CT010', '0010-1', 'Poupança', 11701.64, '2024-10-15');

INSERT INTO tabelaclienteconta (id_conta, id_cliente) VALUES
    ('CT001', 'CL001'),
    ('CT002', 'CL002'),
    ('CT003', 'CL003'),
    ('CT004', 'CL004'),
    ('CT005', 'CL005'),
    ('CT006', 'CL006'),
    ('CT007', 'CL007'),
    ('CT008', 'CL008'),
    ('CT009', 'CL009'),
    ('CT010', 'CL010');

INSERT INTO tabelaemprestimo (id_emprestimo, Status, Prazo, DataInicio, Tipo, Valor, id_cliente) VALUES
    ('E001', 1, 12, '2023-01-01', 'Pessoal', 10000.0, 'CL001'),
    ('E002', 0, 24, '2023-02-01', 'Imobiliário', 20000.0, 'CL002'),
    ('E003', 1, 36, '2023-03-01', 'Automotivo', 30000.0, 'CL003'),
    ('E004', 0, 48, '2023-04-01', 'Consignado', 40000.0, 'CL004'),
    ('E005', 1, 60, '2023-05-01', 'Empresarial', 50000.0, 'CL005'),
    ('E006', 0, 12, '2023-06-01', 'Pessoal', 60000.0, 'CL006'),
    ('E007', 1, 24, '2023-07-01', 'Imobiliário', 70000.0, 'CL007'),
    ('E008', 0, 36, '2023-08-01', 'Automotivo', 80000.0, 'CL008'),
    ('E009', 1, 48, '2023-09-01', 'Consignado', 90000.0, 'CL009'),
    ('E010', 0, 60, '2023-10-01', 'Empresarial', 100000.0, 'CL010');

INSERT INTO tabelapagamentos (id_pagamento, DataPagamento, Status, Valor, id_emprestimo) VALUES
    ('P001', '2023-01-28', 'Atrasado', 833.33, 'E001'),
    ('P002', '2023-02-28', 'A vencer', 833.33, 'E002'),
    ('P003', '2023-03-28', 'Pago', 833.33, 'E003'),
    ('P004', '2023-04-28', 'Atrasado', 833.33, 'E004'),
    ('P005', '2023-05-28', 'A vencer', 833.33, 'E005'),
    ('P006', '2023-06-28', 'Pago', 5000.0, 'E006'),
    ('P007', '2023-07-28', 'Atrasado', 2916.67, 'E007'),
    ('P008', '2023-08-28', 'A vencer', 2222.22, 'E008'),
    ('P009', '2023-09-28', 'Pago', 1875.0, 'E009'),
    ('P010', '2023-10-28', 'Atrasado', 1666.67, 'E010');

-- =====================================================================
-- Consultas da aula
-- =====================================================================
SELECT * FROM tabelaclientes;
SELECT * FROM tabelaemprestimo;

-- =====================================================================
-- Dados dos gráficos da aula de Power BI
-- =====================================================================
-- Gráfico de linha: valor emprestado por ano, trimestre e mês
SELECT YEAR(DataInicio) AS Ano, QUARTER(DataInicio) AS Trimestre, MONTH(DataInicio) AS Mes,
       SUM(Valor) AS ValorEmprestado
FROM tabelaemprestimo
GROUP BY Ano, Trimestre, Mes
ORDER BY Ano, Trimestre, Mes;

-- Gráfico de barras: valor das parcelas por status de pagamento
SELECT p.Status AS StatusPagamento, SUM(p.Valor) AS Valor
FROM tabelapagamentos p
JOIN tabelaemprestimo e ON e.id_emprestimo = p.id_emprestimo   -- relacionamento Pagamento → Empréstimo
GROUP BY p.Status;
