SELECT
    p.categoria,
    COUNT(*) AS qtd_vendas,
    SUM(v.quantidade) AS qtd_itens,
    ROUND(SUM(v.receita_liquida), 2) AS receita_liquida
FROM venda v
JOIN produto p ON p.cod_produto = v.cod_produto
GROUP BY p.categoria
ORDER BY receita_liquida DESC;

SELECT
    cal.ano_mes,
    v.eh_data_dobrada,
    COUNT(*) AS qtd_vendas,
    ROUND(SUM(v.receita_liquida), 2) AS receita_liquida
FROM venda v
JOIN calendario cal ON cal.data = v.data_venda
GROUP BY cal.ano_mes, v.eh_data_dobrada
ORDER BY cal.ano_mes, v.eh_data_dobrada;

SELECT
    v.canal_trafego,
    v.forma_pagamento,
    COUNT(DISTINCT v.id_venda) AS qtd_vendas,
    ROUND(SUM(v.receita_liquida), 2) AS receita_liquida,
    ROUND(SUM(v.receita_liquida) / COUNT(DISTINCT v.id_venda), 2) AS ticket_medio
FROM venda v
GROUP BY v.canal_trafego, v.forma_pagamento
ORDER BY ticket_medio DESC;

SELECT
    pa.nome_pais,
    pa.continente,
    COUNT(*) AS qtd_vendas,
    ROUND(100.0 * SUM(v.devolvido) / COUNT(*), 2) AS pct_devolucao,
    ROUND(SUM(v.receita_liquida), 2) AS receita_liquida
FROM venda v
JOIN pais pa ON pa.cod_pais = v.cod_pais
GROUP BY pa.nome_pais, pa.continente
ORDER BY receita_liquida DESC;

SELECT
    pa.nome_pais,
    cal.ano_mes,
    ROUND(SUM(v.receita_liquida), 2) AS receita_mensal
FROM venda v
JOIN pais pa ON pa.cod_pais = v.cod_pais
JOIN calendario cal ON cal.data = v.data_venda
GROUP BY pa.nome_pais, cal.ano_mes
HAVING SUM(v.receita_liquida) < 1000000
ORDER BY pa.nome_pais, cal.ano_mes;