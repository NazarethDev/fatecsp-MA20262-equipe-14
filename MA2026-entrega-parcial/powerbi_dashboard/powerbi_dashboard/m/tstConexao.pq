let
    Fonte = Odbc.Query(pConexaoODBC,
        "SELECT sqlite_version()                    AS versao,
                (SELECT COUNT(*) FROM pais)     AS pais,
                (SELECT COUNT(*) FROM produto)  AS produto,
                (SELECT COUNT(*) FROM calendario)    AS calendario,
                (SELECT COUNT(*) FROM venda)  AS venda")
in
    Fonte