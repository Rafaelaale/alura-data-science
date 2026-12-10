// Power BI — Transformar dados (Power Query)
// TabelaClienteConta normalizada (2FN): remove NomeCliente e TipoConta,
// ficando só com a chave composta id_conta + id_cliente.
let
    Fonte = Excel.Workbook(File.Contents("flexempresta_normalizada.xlsx"), null, true),
    TabelaClienteConta_Sheet = Fonte{[Item="TabelaClienteConta", Kind="Sheet"]}[Data],
    #"Cabeçalhos Promovidos" = Table.PromoteHeaders(TabelaClienteConta_Sheet, [PromoteAllScalars=true]),
    #"Tipo Alterado" = Table.TransformColumnTypes(#"Cabeçalhos Promovidos", {{"id_conta", Int64.Type}, {"id_cliente", Int64.Type}}),
    #"Colunas Removidas" = Table.RemoveColumns(#"Tipo Alterado", {"NomeCliente", "TipoConta"}, MissingField.Ignore)
in
    #"Colunas Removidas"
