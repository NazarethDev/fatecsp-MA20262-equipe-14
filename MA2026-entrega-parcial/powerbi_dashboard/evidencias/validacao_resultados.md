# Validação de resultados — Dashboard no PowerBI (DoubleDates)

## V-1 — País

| `dim_pais[nome_pais]` | `dim_pais[continente]` | `[qtd_vendas]` | `[pct_devolucao]` | `[receita_liquida]` |
|:---|:---|---:|---:|---:|
| Australia | Oceania | 8714 | 14.83 | 8698940.71 |
| Germany | Europa | 8606 | 15.43 | 8566995.25 |
| UAE | Ásia | 8599 | 14.84 | 8541233.92 |
| India | Ásia | 8554 | 14.62 | 8509138 |
| Canada | América do Norte | 8586 | 15.29 | 8506629.46 |
| USA | América do Norte | 8469 | 14.33 | 8450978.82 |
| UK | Europa | 8472 | 14.32 | 8372019.42 |

## V-2 — Totais e KPIs da rede

| `[fat_bruto]` | `[faturamento]` | `[qtd_pedidos]` | `[ticket_medio]` | `[margem_pos_frete]` | `[devolucao_pct]` |
|---:|---:|---:|---:|---:|---:|
| 72864984.43 | 59645935.58 | 60000 | 994.1 | 98.6 | 14.8 |

## V-3 — Categorias

| `dim_produto[categoria]` | `[qtd_vendas]` | `[qtd_itens]` | `[receita_liquida]` |
|:---|---:|---:|---:|
| Sports | 44758 | 134514 | 44420638.89 |
| Home Decor | 11395 | 34463 | 11412404.33 |
| Footwear | 2928 | 8793 | 2870775.72 |
| Fashion | 769 | 2327 | 768999.65 |
| Electronics | 118 | 379 | 137840.73 |
| Beauty | 32 | 98 | 35276.26 |

## V-4 — Canal e Forma de pagamento

| `fato_vendas[canal_trafego]` | `fato_vendas[forma_pagamento]` | `[qtd_vendas]` | `[receita_liquida]` |
|:---|:---|---:|---:|
| Direct | Apple Pay | 2381 | 2341346.19 |
| Direct | Cash on Delivery | 2421 | 2361252.13 |
| Direct | Credit Card | 2453 | 2436758 |
| Direct | Debit Card | 2405 | 2487837.92 |
| Direct | PayPal | 2301 | 2325947.09 |
| Email | Apple Pay | 2405 | 2411636.41 |
| Email | Cash on Delivery | 2336 | 2267129.53 |
| Email | Credit Card | 2428 | 2379871.43 |
| Email | Debit Card | 2358 | 2375818.21 |
| Email | PayPal | 2395 | 2389488.09 |
| Organic | Apple Pay | 2399 | 2383558.41 |
| Organic | Cash on Delivery | 2386 | 2339948.39 |
| Organic | Credit Card | 2436 | 2444951.5 |
| Organic | Debit Card | 2408 | 2342681.52 |
| Organic | PayPal | 2446 | 2396525.08 |
| Paid Ads | Apple Pay | 2473 | 2493659.76 |
| Paid Ads | Cash on Delivery | 2431 | 2435988.72 |
| Paid Ads | Credit Card | 2336 | 2298894.61 |
| Paid Ads | Debit Card | 2387 | 2366164.72 |
| Paid Ads | PayPal | 2391 | 2344670.39 |
| Social Media | Apple Pay | 2458 | 2479756.44 |
| Social Media | Cash on Delivery | 2458 | 2466332.47 |
| Social Media | Credit Card | 2345 | 2337773.66 |
| Social Media | Debit Card | 2378 | 2330637.53 |
| Social Media | PayPal | 2385 | 2407307.38 |

## V-5 — Dobradas por ano_mês

| `dim_tempo[ano_mes]` | `fato_vendas[eh_data_dobrada]` | `[qtd_vendas]` | `[receita_liquida]` |
|:---|:---|---:|---:|
| 2023-01 | Não | 2039 | 2032049.51 |
| 2023-01 | Sim | 67 | 70623.72 |
| 2023-02 | Não | 1793 | 1820986.91 |
| 2023-02 | Sim | 54 | 51344.92 |
| 2023-03 | Não | 2028 | 2067608.2 |
| 2023-03 | Sim | 68 | 65371.84 |
| 2023-04 | Não | 1971 | 1981531.27 |
| 2023-04 | Sim | 55 | 46832.31 |
| 2023-05 | Não | 1947 | 1974001.91 |
| 2023-05 | Sim | 66 | 71227.9 |
| 2023-06 | Não | 1923 | 1895330.33 |
| 2023-06 | Sim | 66 | 68281.2 |
| 2023-07 | Não | 1967 | 1924710.37 |
| 2023-07 | Sim | 66 | 66462.36 |
| 2023-08 | Não | 2050 | 1953252.34 |
| 2023-08 | Sim | 73 | 69009.99 |
| 2023-09 | Não | 1984 | 1934199.38 |
| 2023-09 | Sim | 58 | 59810.26 |
| 2023-10 | Não | 1940 | 1942757.21 |
| 2023-10 | Sim | 72 | 73658.74 |
| 2023-11 | Não | 1885 | 1905711.58 |
| 2023-11 | Sim | 57 | 61434.17 |
| 2023-12 | Não | 1956 | 1919286.11 |
| 2023-12 | Sim | 60 | 61253.39 |
| 2024-01 | Não | 2081 | 2068836.37 |
| 2024-01 | Sim | 56 | 49579.28 |
| 2024-02 | Não | 1808 | 1790965.81 |
| 2024-02 | Sim | 59 | 49735.73 |
| 2024-03 | Não | 1989 | 1890016.82 |
| 2024-03 | Sim | 72 | 86920.3 |
| 2024-04 | Não | 1870 | 1847920.85 |
| 2024-04 | Sim | 62 | 60809.57 |
| 2024-05 | Não | 2030 | 2043935.22 |
| 2024-05 | Sim | 60 | 57393.82 |
| 2024-06 | Não | 2002 | 1948408.15 |
| 2024-06 | Sim | 67 | 68536.83 |
| 2024-07 | Não | 2082 | 2025376.5 |
| 2024-07 | Sim | 72 | 75002.58 |
| 2024-08 | Não | 2023 | 2039369.08 |
| 2024-08 | Sim | 62 | 63842.16 |
| 2024-09 | Não | 1909 | 1957322.01 |
| 2024-09 | Sim | 81 | 70059.56 |
| 2024-10 | Não | 2029 | 2020182.87 |
| 2024-10 | Sim | 80 | 86902.8 |
| 2024-11 | Não | 1894 | 1893022.27 |
| 2024-11 | Sim | 61 | 69741.01 |
| 2024-12 | Não | 1949 | 1914687.83 |
| 2024-12 | Sim | 54 | 49052.63 |
| 2025-01 | Não | 1993 | 1924311.44 |
| 2025-01 | Sim | 74 | 80151.27 |
| 2025-02 | Não | 1704 | 1686958.71 |
| 2025-02 | Sim | 69 | 58386.42 |
| 2025-03 | Não | 2021 | 2041440.96 |
| 2025-03 | Sim | 61 | 52468.27 |
| 2025-04 | Não | 1988 | 1984665.26 |
| 2025-04 | Sim | 71 | 68561.29 |
| 2025-05 | Não | 2028 | 2076535.45 |
| 2025-05 | Sim | 62 | 65812.57 |
| 2025-06 | Não | 1168 | 1202368.18 |
| 2025-06 | Sim | 64 | 59919.79 |

## V-6 — Top 10 produtos por código

| `dim_produto[cod_produto]` | `dim_produto[categoria]` | `[qtd_itens]` | `[faturamento]` |
|---:|:---|---:|---:|
| 3345 | Sports | 66 | 26020.15 |
| 3075 | Sports | 70 | 24599.69 |
| 3021 | Sports | 67 | 24038.95 |
| 6534 | Sports | 63 | 23876.33 |
| 6577 | Sports | 50 | 23671.35 |
| 2191 | Sports | 49 | 22838.42 |
| 4294 | Sports | 46 | 22582.56 |
| 2674 | Sports | 51 | 22439.74 |
| 4642 | Sports | 58 | 22337.64 |
| 7498 | Sports | 45 | 21377.58 |

## V-CONF

| `[linhas_vendas]` | `[sem_produto]` | `[sem_pais]` | `[sem_data]` | `[pk_duplicada]` | `[dif_faturamento]` | `[dif_lucro]` |
|---:|---:|---:|---:|---:|---:|---:|
| 60000 | 0 | 0 | 0 | 0 | 0 | 0 |
