SELECT
    'Linhas de vendas' AS indicador,
    (SELECT COUNT(*)
     FROM stg_vendas
     WHERE TRIM(COALESCE(order_id, '')) <> '') AS staging,

    (SELECT COUNT(*)
     FROM venda) AS banco,

    (SELECT COUNT(*)
     FROM venda) -
    (SELECT COUNT(*)
     FROM stg_vendas
     WHERE TRIM(COALESCE(order_id, '')) <> '') AS diferenca

UNION ALL

SELECT
    'Receita líquida',

    (SELECT ROUND(
        SUM(CAST(REPLACE(TRIM(revenue), ',', '.') AS DECIMAL(12,2))), 2)
     FROM stg_vendas
     WHERE TRIM(COALESCE(order_id, '')) <> ''),

    (SELECT ROUND(SUM(receita_liquida), 2)
     FROM venda),

    ROUND(
        (SELECT SUM(receita_liquida)
         FROM venda)
        -
        (SELECT SUM(CAST(REPLACE(TRIM(revenue), ',', '.') AS DECIMAL(12,2)))
         FROM stg_vendas
         WHERE TRIM(COALESCE(order_id, '')) <> ''),
        2
    ) AS diferenca;


PRAGMA foreign_key_check;



SELECT
    'Vendas sem data' AS teste,
    COUNT(*) AS ocorrencias
FROM venda v
LEFT JOIN calendario cal
    ON cal.data = v.data_venda
WHERE cal.data IS NULL

UNION ALL

SELECT
    'Vendas sem produto',
    COUNT(*)
FROM venda v
LEFT JOIN produto p
    ON p.cod_produto = v.cod_produto
WHERE p.cod_produto IS NULL

UNION ALL

SELECT
    'Vendas sem país',
    COUNT(*)
FROM venda v
LEFT JOIN pais pa
    ON pa.cod_pais = v.cod_pais
WHERE pa.cod_pais IS NULL;
