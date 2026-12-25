# SQL e MySQL (Alura)

Scripts e bancos do curso de MySQL e análise de dados da Alura.

## Bancos

- **insight_places**: aluguéis de hospedagens (enderecos, clientes, proprietarios, hospedagens, alugueis, avaliacoes, 10.000 linhas cada) e procedures.
- **flexempresta**: banco de empréstimos (cliente, conta, colaborador, departamento, emprestimo, pagamento, score_credito, telefone_cliente).

## Arquivos

| Arquivo | Para que serve |
|---|---|
| `Aula_MySQL_1.sql` a `Aula_MySQL_11.sql` | Comandos de cada aula do curso |
| `criar_tabelas.sql`, `Insight-Places_criar_tabelas.sql` | Criam as tabelas do insight_places |
| `corrigir_tabelas.sql`, `Insight-Places_corrigir_tabelas.sql` | Ajustes nas tabelas |
| `1-enderecos.sql` a `6-avaliacoes.sql`, `dados_*.sql` | Dados de cada tabela |
| `importar_todos.sql`, `dados_importar_todos.sql` | Importam todos os dados de uma vez |
| `flexempresta_original.sql` | Banco flexempresta original |
| `init_*.sql`, `scripts_init_*.sql` | Scripts de inicialização |
| `backup.sql`, `backup_insight_places.sql` | Backups antigos |
| `backup_mysql_24-12.sql` | Backup completo de 24/12 (insight_places e flexempresta, com procedures) |
| `insight-places/` | Procedures do insight_places |
| `mysql-analise-de-dados/` | Material do curso, scripts por vídeo e diagrama das tabelas |

## Restaurar o backup de 24/12 (PowerShell)

```powershell
$m = (Get-ChildItem "C:\Program Files\MySQL" -Recurse -Filter mysql.exe | Select-Object -First 1).FullName
cmd /c "`"$m`" -u root -p < backup_mysql_24-12.sql"
```

O MySQL pede a senha do root no prompt.
