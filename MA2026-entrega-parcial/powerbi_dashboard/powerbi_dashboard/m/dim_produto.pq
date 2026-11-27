let
    Fonte = Odbc.Query(pConexaoODBC,
        "SELECT cod_produto, categoria, preco_ref FROM produto"),
    Tipos = Table.TransformColumnTypes(Fonte, {
        {"cod_produto", type text}, {"categoria", type text},
        {"preco_ref", Currency.Type}}, "en-US")
in
    Tipos