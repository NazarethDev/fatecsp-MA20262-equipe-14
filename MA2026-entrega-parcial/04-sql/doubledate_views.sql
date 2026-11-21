DROP VIEW IF EXISTS fato_vendas;
DROP VIEW IF EXISTS dim_tempo;
DROP VIEW IF EXISTS dim_produto;
DROP VIEW IF EXISTS dim_pais;

CREATE VIEW dim_pais AS
SELECT cod_pais, nome_pais AS pais, continente
FROM pais;

CREATE VIEW dim_produto AS
SELECT cod_produto, categoria, preco_ref
FROM produto;

CREATE VIEW dim_tempo AS
SELECT data, ano, mes, nome_mes, ano_mes, mes_inicio,
       trimestre, dia_semana, nome_dia, fim_de_semana, feriado
FROM calendario;

CREATE VIEW fato_vendas AS
SELECT
    v.id_venda,
    v.data_venda AS data,
    cal.ano_mes,
    v.eh_data_dobrada,
    v.id_cliente,
    v.cod_produto,
    p.categoria,
    v.cod_pais,
    pa.continente,
    v.canal_trafego,
    v.forma_pagamento,
    v.quantidade,
    v.preco_unitario,
    v.desconto_pct,
    v.valor_bruto,
    v.valor_desconto,
    v.preco_descontado,
    v.receita_liquida,
    v.lucro,
    v.frete,
    v.avaliacao,
    v.devolvido
FROM venda v
JOIN calendario cal ON cal.data = v.data_venda
JOIN produto p ON p.cod_produto = v.cod_produto
JOIN pais pa ON pa.cod_pais = v.cod_pais;