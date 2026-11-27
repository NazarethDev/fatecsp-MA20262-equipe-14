# Etapa 4 — Banco de Dados & SQL (`doubledate.db`)

## 1. Objetivo da Etapa
Persistir os dados tratados da **Etapa 2** (`DoubleDateECommerce_PowerQuery.xlsx`) em um banco de dados relacional **SQLite** (`doubledate.db`), garantindo integridade referencial e regras de domínio via DDL, respondendo às perguntas de negócio por meio de consultas analíticas SQL (`C1` a `C5`) e disponibilizando uma camada em estrela (*views*) pronta para consumo no Power BI.

---

## 2. Ambiente e Ferramentas
* **SGBD:** SQLite 
* **Ferramenta de Administração:** DB Browser for SQLite (DB4S)
* **Codificação dos scripts e CSVs:** UTF-8 (separador `;` nos CSVs)
* **Integridade Referencial:** `PRAGMA foreign_keys = ON;` ativo em todos os scripts de estrutura e carga.

---

## 3. Estrutura de Arquivos (`MA2026-entrega-parcial/04-sql/`)
* `doubledate.db` — Banco de dados SQLite com tabelas normalizadas, índices, *staging* e *views*.
* `doubledate_ddl.sql` — Criação da estrutura (tabelas dimensionais, fato, índices e *staging*).
* `doubledate_carga.sql` — Carga (DML) do calendário contínuo e das tabelas finais a partir da *staging*.
* `doubledate_consultas.sql` — Consultas analíticas (`C1` a `C5`).
* `doubledate_views.sql` — Camada analítica em modelo estrela (`dim_pais`, `dim_produto`, `dim_tempo`, `fato_vendas`).
* `doubledate_conferencia.sql` — Testes de batimento (diferença zero), integridade referencial (`PRAGMA foreign_key_check`) e detecção de órfãos.
* `csv/` — Arquivos CSV exportados da Etapa 2 (`fvendas.csv`, `dPaises.csv`, `lst_categoria.csv`, `lst_pagamento.csv`, `lst_trafego.csv`, `cad_PaisChave.csv`).
* `docs/` — Documentação do modelo relacional (`modelo_relacional.md`) e diagrama ER (`diagrama_er.png`).
* `evidencias/` — Capturas de tela da estrutura, plano de execução (`EXPLAIN QUERY PLAN`) e resultados exportados das consultas e conferências.

---

## 4. Ordem de Execução dos Scripts
1. Abrir/criar `doubledate.db` no DB4S com **Chaves Estrangeiras (Foreign Keys)** ativadas e codificação **UTF-8**.
2. Executar `doubledate_ddl.sql` (`F5`) e gravar alterações (`Ctrl+S`).
3. Importar `csv/fvendas.csv` para `stg_vendas` e `csv/dPaises.csv` para `stg_paises` (`Arquivo → Importar → Tabela de arquivo CSV...`, separador `;`, UTF-8, cabeçalho na 1ª linha) e gravar alterações (`Ctrl+S`).
4. Executar `doubledate_carga.sql` (`F5`) e gravar alterações (`Ctrl+S`).
5. Executar `doubledate_views.sql` (`F5`) e gravar alterações (`Ctrl+S`).
6. Executar `doubledate_consultas.sql` (consulta por consulta com `Ctrl+Enter`) e `doubledate_conferencia.sql` (`F5`) para validação.

---

## 5. Decisões Técnicas e Pendências Herdadas
* **Recorte do Calendário:** A tabela `calendario` foi gerada via CTE recursiva cobrindo de `2023-01-01` a `2025-12-31` (1.096 dias) para abranger integralmente o intervalo de datas de vendas da base (`01/01/2023` a `18/06/2025`).
* **Linhagem e Manutenção:** Nenhuma correção manual (`UPDATE`/`DELETE` pontual) é realizada no banco; eventuais ajustes de regra de negócio são feitos na Etapa 1/2 e recarregados via script.
* **Prévia da Conexão com o Power BI (Etapa 5):** A conexão será feita via **ODBC** (*SQLite3 ODBC Driver*) em modo **Importar**, consumindo exclusivamente as *views* da camada analítica (`dim_pais`, `dim_produto`, `dim_tempo` e `fato_vendas`), configurando os relacionamentos `N:1` manualmente no modelo do Power BI.

## 6. Validação de Dados (Consultas de Prova)

Abaixo estão os resultados das consultas SQL executadas no banco `doubledate.db` (via DB4S) comparados com as medidas e visuais do painel no Power BI:

| Consulta SQL (DB4S) | Valor Esperado (SQL) | Medida / Visual (Power BI) | Valor Obtido (Power BI) | Status |
| :--- | :--- | :--- | :--- | :---: |
| `SELECT COUNT(*) FROM venda;` | `60.000` | `[Conf Linhas fato_vendas]` | `60.000` | ✅ |
| `SELECT ROUND(SUM(receita_liquida),2) FROM venda;` | `59.645.935,58` | `[Faturamento]` (Cartão V1 - Pág. 1) | `59.645.935,58` | ✅ |
| `SELECT cod_pais, ROUND(SUM(receita_liquida),2) FROM venda GROUP BY 1 ORDER BY 2 DESC;` | AUS: `8.698.940,71` \| DEU: `8.566.995,25` \| UAE: `8.541.233,92` \| IND: `8.509.138,00` \| CAN: `8.506.629,46` \| USA: `8.450.978,82` \| GBR: `8.372.019,42` | Barras V3 (Pág. 1) | Valores idênticos ao SQL | ✅ |
| `SELECT p.categoria, ROUND(SUM(v.receita_liquida),2) FROM venda v JOIN produto p USING (cod_produto) GROUP BY 1 ORDER BY 2 DESC;` | Sports: `44.420.638,89` \| Home Decor: `11.412.404,33` \| Footwear: `2.870.775,72` \| Fashion: `768.999,65` \| Electronics: `137.840,73` \| Beauty: `35.276,26` | Treemap V3 (Pág. 2) | Valores idênticos ao SQL | ✅ |
| `SELECT canal_trafego, ROUND(SUM(receita_liquida),2) FROM venda GROUP BY 1 ORDER BY 2 DESC;` | Social Media: `12.021.807,48` \| Direct: `11.953.141,33` \| Paid Ads: `11.939.378,20` \| Organic: `11.907.664,90` \| Email: `11.823.943,67` | Segmentação `canal_trafego` + `[Faturamento]` | Valores idênticos ao SQL | ✅ |
| `SELECT eh_data_dobrada, COUNT(DISTINCT data_venda), COUNT(*), ROUND(SUM(receita_liquida),2) FROM venda GROUP BY 1;` | **Não:** 870 dias, 58.051 pedidos, `57.707.748,90`<br>**Sim:** 30 dias, 1.949 pedidos, `1.938.186,68` | Matriz V4 (Pág. 3) | Valores idênticos ao SQL | ✅ |
