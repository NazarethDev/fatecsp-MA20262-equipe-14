let
    Fonte = Odbc.Query(pConexaoODBC,
        "SELECT cod_pais, nome_pais, continente FROM pais"),
    Tipos = Table.TransformColumnTypes(Fonte, {
        {"cod_pais", type text}, {"nome_pais", type text}, {"continente", type text}}, "en-US")
in
    Tipos