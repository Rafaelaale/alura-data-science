# 🗂️ Modelagem de Dados — Modelo Conceitual (FlexEmpresta)

Projeto de **modelagem de dados relacional** para uma empresa fictícia de empréstimos, a **FlexEmpresta**. Ela guardava tudo em **uma única planilha de Excel**, e o resultado eram dados repetidos e difíceis de manter.
Aqui eu transformo as regras de negócio da empresa em um **Diagrama Entidade-Relacionamento (DER)** pronto para virar um banco de dados.

> 📚 Desenvolvido durante a formação **Modelagem de Dados** da Alura (curso *Entidades, atributos e relacionamentos*).

![Modelo conceitual da FlexEmpresta](img/modelo-conceitual-flexempresta.png)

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

## 🔗 Regras de negócio representadas

- Ao cadastrar um cliente, é feita uma consulta de score e criada uma conta.
- Um empréstimo é liberado para um único cliente; um cliente pode ter vários.
- Um empréstimo pode ter várias parcelas (pagamentos).
- Um colaborador vendedor gerencia os dados do cliente.
- Um departamento é gerenciado por um colaborador e precisa de pelo menos 2 colaboradores.

## 🧰 Ferramentas e conceitos

`Modelagem Conceitual` · `DER / Notação Chen` · `Cardinalidade` · `Entidade fraca` · `Entidade associativa` · `Atributos chave, multivalorado e composto` · `Visual Paradigm` · `Bancos relacionais`

## 🚧 Próximos passos

- [x] Modelo conceitual
- [ ] Modelo lógico (chaves primárias e estrangeiras)
- [ ] Normalização (1FN, 2FN, 3FN)
- [ ] Modelo físico e criação do banco em MySQL

---

*Desenvolvido por Rafael Alexandre Oliveira Araujo*
