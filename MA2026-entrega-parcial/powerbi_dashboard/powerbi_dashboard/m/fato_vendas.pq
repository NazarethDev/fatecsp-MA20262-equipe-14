let
    Fonte = Odbc.Query(pConexaoODBC,
        "SELECT id_venda, data_venda, eh_data_dobrada, id_cliente, cod_produto, cod_pais,
                canal_trafego, forma_pagamento, quantidade, preco_unitario, desconto_pct,
                valor_bruto, valor_desconto, preco_descontado, receita_liquida, lucro,
                frete, avaliacao, devolvido
         FROM venda"),
    Tipos = Table.TransformColumnTypes(Fonte, {
        {"id_venda", Int64.Type}, {"data_venda", type date}, {"eh_data_dobrada", type text},
        {"id_cliente", Int64.Type}, {"cod_produto", type text}, {"cod_pais", type text},
        {"canal_trafego", type text}, {"forma_pagamento", type text},
        {"quantidade", Int64.Type}, {"preco_unitario", Currency.Type},
        {"desconto_pct", type number}, {"valor_bruto", Currency.Type},
        {"valor_desconto", Currency.Type}, {"preco_descontado", Currency.Type},
        {"receita_liquida", Currency.Type}, {"lucro", Currency.Type},
        {"frete", Currency.Type}, {"avaliacao", type number},
        {"devolvido", Int64.Type}}, "en-US")
in
    Tipos