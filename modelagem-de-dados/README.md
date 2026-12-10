# 🗂️ Modelagem de Dados — FlexEmpresta (conceitual → lógico → MySQL)

Projeto de **modelagem de dados relacional** para uma empresa fictícia de empréstimos, a **FlexEmpresta**. Ela guardava tudo em **uma única planilha de Excel**, e o resultado eram dados repetidos e difíceis de manter.
Aqui eu transformo as regras de negócio da empresa em um **Diagrama Entidade-Relacionamento (DER)** pronto para virar um banco de dados.

> 📚 Desenvolvido durante a formação **Modelagem de Dados** da Alura.

| Etapa | Entrega |
|---|---|
| Modelo conceitual (DER, notação Chen) | [`img/modelo-conceitual-flexempresta.png`](img/modelo-conceitual-flexempresta.png) |
| Modelo lógico (tabelas, PK, FK, cardinalidades) | [`img/modelo-logico-flexempresta.png`](img/modelo-logico-flexempresta.png) |
| Modelo físico (script MySQL testado) | [`sql/flexempresta.sql`](sql/flexempresta.sql) |

### Modelo conceitual
![Modelo conceitual da FlexEmpresta](img/modelo-conceitual-flexempresta.png)

### Modelo lógico
![Modelo lógico da FlexEmpresta](img/modelo-logico-flexempresta.png)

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

## 💾 Modelo físico (MySQL)

O script [`sql/flexempresta.sql`](sql/flexempresta.sql) cria o banco, as 8 tabelas com PK, FK, `UNIQUE` e `CHECK`, insere uma amostra de dados e traz consultas com `JOIN` (gerente de cada cliente, total pago por empréstimo e titulares de conta conjunta).

```bash
mysql -u root -p < sql/flexempresta.sql
```

Testei o script em MariaDB: as FKs recusam um registro órfão (`ERROR 1452 … foreign key constraint fails`).

## 🔗 Regras de negócio representadas

- Ao cadastrar um cliente, é feita uma consulta de score e criada uma conta.
- Um empréstimo é liberado para um único cliente; um cliente pode ter vários.
- Um empréstimo pode ter várias parcelas (pagamentos).
- Um colaborador vendedor gerencia os dados do cliente.
- Um departamento é gerenciado por um colaborador e precisa de pelo menos 2 colaboradores.

## 🧰 Ferramentas e conceitos

`Modelagem Conceitual` · `DER / Notação Chen` · `Cardinalidade` · `Entidade fraca` · `Entidade associativa` · `Atributos chave, multivalorado e composto` · `Modelo lógico` · `PK / FK / chave composta` · `MySQL` · `Visual Paradigm` · `Bancos relacionais`

## 🚧 Próximos passos

- [x] Modelo conceitual
- [x] Modelo lógico (chaves primárias e estrangeiras)
- [x] Script MySQL do modelo físico
- [ ] Normalização (1FN, 2FN, 3FN) — em andamento

---

*Desenvolvido por Rafael Alexandre Oliveira Araujo*
