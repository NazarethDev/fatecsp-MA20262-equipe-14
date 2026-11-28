PRAGMA foreign_keys = ON;

DELETE FROM venda;
DELETE FROM produto;
DELETE FROM pais;
DELETE FROM calendario;

INSERT INTO calendario (
    data, ano, mes, nome_mes, ano_mes, mes_inicio,
    trimestre, dia_semana, nome_dia, fim_de_semana, feriado
)
WITH RECURSIVE dias (d) AS (
    SELECT DATE('2023-01-01')
    UNION ALL
    SELECT DATE(d, '+1 day') FROM dias WHERE d < '2025-12-31'
)
SELECT
    d,
    CAST(SUBSTR(d, 1, 4) AS INT),
    CAST(SUBSTR(d, 6, 2) AS INT),
    CASE CAST(SUBSTR(d, 6, 2) AS INT)
        WHEN 1 THEN 'Janeiro'   WHEN 2 THEN 'Fevereiro' WHEN 3 THEN 'Março'
        WHEN 4 THEN 'Abril'     WHEN 5 THEN 'Maio'      WHEN 6 THEN 'Junho'
        WHEN 7 THEN 'Julho'     WHEN 8 THEN 'Agosto'    WHEN 9 THEN 'Setembro'
        WHEN 10 THEN 'Outubro'  WHEN 11 THEN 'Novembro' ELSE 'Dezembro'
    END,
    SUBSTR(d, 1, 7),
    SUBSTR(d, 1, 7) || '-01',
    'T' || ((CAST(SUBSTR(d, 6, 2) AS INT) + 2) / 3),
    (CAST(STRFTIME('%w', d) AS INT) + 6) % 7 + 1,
    CASE CAST(STRFTIME('%w', d) AS INT)
        WHEN 0 THEN 'domingo'      WHEN 1 THEN 'segunda-feira'
        WHEN 2 THEN 'terça-feira'  WHEN 3 THEN 'quarta-feira'
        WHEN 4 THEN 'quinta-feira' WHEN 5 THEN 'sexta-feira'
        ELSE 'sábado'
    END,
    CASE WHEN STRFTIME('%w', d) IN ('0', '6') THEN 'Sim' ELSE 'Não' END,
    CASE WHEN SUBSTR(d, 6, 5) IN ('01-01', '04-21', '05-01', '09-07', '10-12', '11-02', '11-15', '12-25')
         THEN 'Sim' ELSE 'Não' END
FROM dias;

INSERT INTO pais (cod_pais, nome_pais, continente)
SELECT
    TRIM(Cod_padrao),
    TRIM(pais_cliente),
    TRIM(Continente)
FROM stg_paises
WHERE TRIM(COALESCE(Cod_padrao, '')) <> '';

INSERT INTO produto (cod_produto, categoria, preco_ref)
SELECT
    TRIM(product_id),
    MAX(TRIM(product_category)),
    MAX(CAST(REPLACE(TRIM(product_price), ',', '.') AS DECIMAL(10,2)))
FROM stg_vendas
WHERE TRIM(COALESCE(product_id, '')) <> ''
GROUP BY TRIM(product_id);

INSERT INTO venda (
    id_venda, data_venda, eh_data_dobrada, id_cliente, cod_produto, cod_pais,
    canal_trafego, forma_pagamento, quantidade, preco_unitario, desconto_pct,
    valor_bruto, valor_desconto, preco_descontado, receita_liquida, lucro,
    frete, avaliacao, devolvido
)
SELECT
    CAST(TRIM(order_id) AS INT),
    SUBSTR(TRIM(order_date), 7, 4) || '-' || SUBSTR(TRIM(order_date), 4, 2) || '-' || SUBSTR(TRIM(order_date), 1, 2),
    TRIM(Eh_Data_Dobrada),
    CAST(TRIM(customer_id) AS INT),
    TRIM(product_id),
    TRIM(Cod_Pais),
    TRIM(traffic_source),
    TRIM(payment_method),
    CAST(TRIM(quantity) AS INT),
    CAST(REPLACE(TRIM(product_price), ',', '.') AS DECIMAL(10,2)),
    CAST(REPLACE(COALESCE(NULLIF(TRIM(discount_percent), ''), '0'), ',', '.') AS DECIMAL(6,2)),
    CAST(REPLACE(TRIM(Valor_Bruto), ',', '.') AS DECIMAL(12,2)),
    CAST(REPLACE(COALESCE(NULLIF(TRIM(Valor_Desconto), ''), '0'), ',', '.') AS DECIMAL(12,2)),
    CAST(REPLACE(TRIM(discounted_price), ',', '.') AS DECIMAL(10,2)),
    CAST(REPLACE(TRIM(revenue), ',', '.') AS DECIMAL(12,2)),
    CAST(REPLACE(TRIM(profit), ',', '.') AS DECIMAL(12,2)),
    CAST(REPLACE(COALESCE(NULLIF(TRIM(shipping_cost), ''), '0'), ',', '.') AS DECIMAL(10,2)),
    CASE WHEN TRIM(COALESCE(rating, '')) = '' THEN NULL
         ELSE CAST(REPLACE(TRIM(rating), ',', '.') AS DECIMAL(4,1))
    END,
    CAST(TRIM(COALESCE(NULLIF(TRIM(is_returned), ''), '0')) AS INT)
FROM stg_vendas
WHERE TRIM(COALESCE(order_id, '')) <> '';