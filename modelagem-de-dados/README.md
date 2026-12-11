# 🗂️ Modelagem de Dados — FlexEmpresta (conceitual → lógico → normalização → físico/MySQL)

Projeto de **modelagem de dados relacional** para uma empresa fictícia de empréstimos, a **FlexEmpresta**. Ela guardava tudo em **uma única planilha de Excel**, e o resultado eram dados repetidos e difíceis de manter.
Aqui eu transformo as regras de negócio da empresa em um **Diagrama Entidade-Relacionamento (DER)** pronto para virar um banco de dados.

> 📚 Desenvolvido durante a formação **Modelagem de Dados** da Alura.

| Etapa | Entrega |
|---|---|
| Modelo conceitual (DER, notação Chen) | [`img/modelo-conceitual-flexempresta.png`](img/modelo-conceitual-flexempresta.png) |
| Modelo lógico (tabelas, PK, FK, cardinalidades) | [`img/modelo-logico-flexempresta.png`](img/modelo-logico-flexempresta.png) |
| Normalização até a 3FN | [`img/modelo-normalizado-flexempresta.png`](img/modelo-normalizado-flexempresta.png) |
| Modelo físico (tipos, tamanhos, restrições e pé de galinha) | [`img/modelo-fisico-flexempresta.png`](img/modelo-fisico-flexempresta.png) |
| Banco `flexempresta_db` (10 linhas por tabela + consultas) | [`sql/flexempresta_db_modelo_fisico.sql`](sql/flexempresta_db_modelo_fisico.sql) |
| Modelo físico normalizado (MySQL, testado) | [`sql/flexempresta_normalizado.sql`](sql/flexempresta_normalizado.sql) |
| Modelo físico antes da normalização | [`sql/flexempresta.sql`](sql/flexempresta.sql) |
| Planilha original (tudo numa tabela só) | [`planilhas/flexempresta_desnormalizada.xlsx`](planilhas/flexempresta_desnormalizada.xlsx) |
| Planilha normalizada (uma aba por tabela, ligadas por IDs) | [`planilhas/flexempresta_normalizada.xlsx`](planilhas/flexempresta_normalizada.xlsx) |
| FNBC: taxa de juros por tipo de empréstimo | [`planilhas/fnbc_emprestimo.xlsx`](planilhas/fnbc_emprestimo.xlsx) |
| 4FN: idiomas e cursos dos colaboradores | [`planilhas/4fn_colaboradores.xlsx`](planilhas/4fn_colaboradores.xlsx) |
| 5FN: eventos, departamentos e patrocinadores (teste de junção) | [`planilhas/5fn_eventos.xlsx`](planilhas/5fn_eventos.xlsx) |
| Normalização em banco não relacional (MongoDB) | [`mongodb/`](mongodb/) |
| Normalização no Power BI (Power Query) | [`powerbi/TabelaClienteConta.pq`](powerbi/TabelaClienteConta.pq) |

### Modelo conceitual
![Modelo conceitual da FlexEmpresta](img/modelo-conceitual-flexempresta.png)

### Modelo lógico
![Modelo lógico da FlexEmpresta](img/modelo-logico-flexempresta.png)

### Modelo normalizado (3FN)
![Modelo normalizado da FlexEmpresta](img/modelo-normalizado-flexempresta.png)

### Modelo físico
![Modelo físico da FlexEmpresta](img/modelo-fisico-flexempresta.png)

---

## 🎯 O problema

| Antes | Depois |
|---|---|
| Uma planilha só, com clientes, contas, score, empréstimos e pagamentos misturados | 7 entidades, cada uma com responsabilidade única |
| Nome e dados do cliente repetidos a cada pagamento ou consulta de score | Cada dado é registrado uma única vez e ligado por relacionamentos |
| Difícil filtrar, manter e confiar nos dados | Estrutura pronta para um SGBD relacional (MySQL/PostgreSQL) |

## 🛠️ O que eu fiz

1. **Levantamento de requisitos**: transformei as respostas da empresa (objetivos, dados, regras de negócio, crescimento) em requisitos do modelo.
2. **Definição do minimundo e das entidades**: Cliente, Conta, Score de Crédito, Empréstimo, Pagamento, Colaborador e Departamento.
3. **Relacionamentos e cardinalidades (mín., máx.)**: tirados diretamente das regras de negócio.
4. **Atributos**, incluindo atributos-chave, multivalorados e compostos.
5. **Diagrama ER em notação de Peter Chen** no Visual Paradigm.

## 🧠 Decisões de modelagem

- **Entidades fortes x fracas**: Score de Crédito, Conta, Empréstimo e Pagamento só existem ligados a outra entidade, por isso estão em **retângulo duplo** e carregam a chave da entidade de que dependem. Pagamento depende de Empréstimo, que depende de Cliente.
- **Entidade associativa `ClienteConta`**: a regra "contas podem ser conjuntas" gera um relacionamento **N:N** entre Cliente e Conta. Para não repetir dados no banco relacional, criei uma entidade associativa com `IDCliente` e `IDConta`.
- **Cardinalidades guiadas pelo negócio**, não pela intuição:
  - Um cliente faz **(0,n)** empréstimos, mas cada empréstimo é de **(1,1)** cliente.
  - Um departamento precisa de no mínimo **(2,n)** colaboradores e de exatamente **(1,1)** gerente.
- **Tipos de atributo**:
  - `telefones` é **multivalorado**, porque o cliente informa 2 obrigatoriamente.
  - `endereço` é **composto**: rua, bairro, cidade, estado e CEP.
  - Cada entidade tem um **atributo-chave** (`IDCliente`, `IDEmprestimo`…) para identificar os registros de forma única.

## 🧱 Do conceitual para o lógico

- **Cada entidade virou uma tabela** (`TabelaClientes`, `TabelaEmprestimo`…). Os atributos ficam dentro dela.
- **Padrão de nomes**: o prefixo `Tabela` nas tabelas, PascalCase nos campos e um sufixo quando o campo se repete em outra tabela (`NomeColaborador`). As chaves ficam em minúsculas com underline (`id_cliente`).
- **Chave primária (PK)**: identifica cada registro de forma única e nunca é nula.
- **Chave estrangeira (FK)**: a PK de outra tabela, que torna a regra real. Por exemplo, o banco **não aceita** um empréstimo sem cliente.
- **Chave composta**: `TabelaClienteConta` usa `id_clientes + id_conta` como PK, e cada uma também é FK.
- **Relação dupla Departamento ↔ Colaboradores**: o colaborador *pertence* a um departamento, e um colaborador *gerencia* o departamento.

## 🧹 Normalização — "a chave, a chave inteira, e nada além da chave"

| Forma normal | Problema encontrado | O que eu fiz |
|---|---|---|
| **1FN**: campos atômicos | `Telefones` era multivalorado e `EnderecoCompleto` era composto | Criei a `TabelaTelefones` (cliente (1,1) → (2,n) telefones) e dividi o endereço em `Rua`, `Bairro`, `Cidade`, `Estado` e `CEP` |
| **2FN**: sem dependência parcial | Em `TabelaClienteConta`, `NomeCliente` dependia só de `id_cliente` e `TipoConta` só de `id_conta` | A tabela ficou só com a chave composta `id_conta + id_cliente` |
| **3FN**: sem dependência transitiva | `id_emprestimo → id_cliente → NomeCliente` e `id_departamento → id_colaborador → NomeColaboradorGerente` | Removi os dois nomes. Eles vêm por `JOIN` das tabelas de origem |

A normalização elimina as **anomalias** de inserção (dados repetidos a cada cadastro), de alteração (mudar o nome em várias tabelas) e de remoção (apagar parte do endereço e perder o endereço inteiro).

### Além da 3FN

| Forma normal | Dependência | Exemplo no FlexEmpresta | Resultado |
|---|---|---|---|
| **FNBC** | `Tipo → TaxaJuros`, e `Tipo` não é chave candidata | Taxa de juros dentro de Empréstimo | Nova tabela `Tipo / TaxaJuros` |
| **4FN** | Multivalorada: colaborador →→ idioma e colaborador →→ curso | Idiomas e cursos repetidos em Colaboradores | Tabelas separadas de Idiomas e Cursos |
| **5FN** | De junção | Evento × Departamento × Patrocinador | Decompor gera tupla falsa, então a tabela fica inteira |

Também apliquei a normalização fora do banco relacional: no **MongoDB** (documentos embutidos ou referenciados) e no **Power BI** (remoção de colunas no Power Query).

## 🏗️ Modelo físico

- **Tipos de dados:** `VARCHAR` para textos e IDs, `CHAR` para tamanho fixo (Estado, CEP), `DATE`, `INTEGER`, `DECIMAL` para dinheiro e `BOOLEAN` para o status do empréstimo.
- **Tamanhos:** IDs `VARCHAR(20)`, CPF e telefones `VARCHAR(11)`, nomes `VARCHAR(50)`, `CHAR(2)` e `CHAR(8)`.
- **Restrições de integridade:** `NOT NULL` em todas as colunas, `CHECK (idade >= 18)`, mínimo de 2 telefones e mínimo de 2 colaboradores por departamento.
- **Relacionamentos em pé de galinha:** substituem a seta e os números entre parênteses do modelo lógico.
- **Banco `flexempresta_db`:** 10 linhas fictícias por tabela. Como o MySQL não aceita `CURDATE()` em `CHECK`, a regra de idade virou trigger. O script também traz as consultas usadas nos gráficos do Power BI (valor por mês e valor por status de pagamento).

## 💾 Modelo físico (MySQL)

O script [`sql/flexempresta_normalizado.sql`](sql/flexempresta_normalizado.sql) é a versão final, normalizada até a 3FN. Ele cria o banco, as 8 tabelas com PK, FK, `UNIQUE` e `CHECK`, insere uma amostra de dados e traz consultas com `JOIN` (gerente de cada cliente, total pago por empréstimo titulares de conta conjunta, telefones de cada cliente e gerente de cada departamento).

```bash
mysql -u root -p < sql/flexempresta_normalizado.sql
```

Testei o script em MariaDB: as FKs recusam um registro órfão (`ERROR 1452 … foreign key constraint fails`).

## 🔗 Regras de negócio representadas

- Ao cadastrar um cliente, é feita uma consulta de score e criada uma conta.
- Um empréstimo é liberado para um único cliente; um cliente pode ter vários.
- Um empréstimo pode ter várias parcelas (pagamentos).
- Um colaborador vendedor gerencia os dados do cliente.
- Um departamento é gerenciado por um colaborador e precisa de pelo menos 2 colaboradores.

## 🧰 Ferramentas e conceitos

`Modelagem Conceitual` · `DER / Notação Chen` · `Cardinalidade` · `Entidade fraca` · `Entidade associativa` · `Atributos chave, multivalorado e composto` · `Modelo lógico` · `PK / FK / chave composta` · `Normalização (1FN, 2FN, 3FN, FNBC, 4FN, 5FN)` · `Dependência funcional, parcial e transitiva` · `MySQL` · `Visual Paradigm` · `Bancos relacionais`

## 🚧 Próximos passos

- [x] Modelo conceitual
- [x] Modelo lógico (chaves primárias e estrangeiras)
- [x] Script MySQL do modelo físico
- [x] Normalização (1FN, 2FN, 3FN)
- [x] Script MySQL normalizado
- [x] FNBC, 4FN e 5FN
- [x] Normalização no MongoDB e no Power BI
- [x] Modelo físico (tipos, restrições, pé de galinha) e banco `flexempresta_db`

---

*Desenvolvido por Rafael Alexandre Oliveira Araujo*
