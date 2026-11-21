PRAGMA foreign_keys = ON;

DROP TABLE IF EXISTS venda;
DROP TABLE IF EXISTS produto;
DROP TABLE IF EXISTS pais;
DROP TABLE IF EXISTS calendario;

DROP TABLE IF EXISTS stg_vendas;
DROP TABLE IF EXISTS stg_paises;

CREATE TABLE pais (
    cod_pais    VARCHAR(10) NOT NULL,
    nome_pais   VARCHAR(50) NOT NULL,
    continente  VARCHAR(30) NOT NULL,
    CONSTRAINT pk_pais PRIMARY KEY (cod_pais)
);

CREATE TABLE produto (
    cod_produto VARCHAR(20)   NOT NULL,
    categoria   VARCHAR(30)   NOT NULL,
    preco_ref   DECIMAL(10,2) NOT NULL,
    CONSTRAINT pk_produto PRIMARY KEY (cod_produto),
    CONSTRAINT ck_produto_preco CHECK (preco_ref >= 0)
);

CREATE TABLE calendario (
    data          DATE        NOT NULL,
    ano           INT         NOT NULL,
    mes           INT         NOT NULL,
    nome_mes      VARCHAR(15) NOT NULL,
    ano_mes       CHAR(7)     NOT NULL,
    mes_inicio    DATE        NOT NULL,
    trimestre     CHAR(2)     NOT NULL,
    dia_semana    INT         NOT NULL,
    nome_dia      VARCHAR(20) NOT NULL,
    fim_de_semana CHAR(3)     NOT NULL,
    feriado       CHAR(3)     NOT NULL,
    CONSTRAINT pk_calendario PRIMARY KEY (data)
);

CREATE TABLE venda (
    id_venda         INT           NOT NULL,
    data_venda       DATE          NOT NULL,
    eh_data_dobrada  CHAR(3)       NOT NULL,
    id_cliente       INT           NOT NULL,
    cod_produto      VARCHAR(20)   NOT NULL,
    cod_pais         VARCHAR(10)   NOT NULL,
    canal_trafego    VARCHAR(30)   NOT NULL,
    forma_pagamento  VARCHAR(30)   NOT NULL,
    quantidade       INT           NOT NULL,
    preco_unitario   DECIMAL(10,2) NOT NULL,
    desconto_pct     DECIMAL(6,2)  NOT NULL DEFAULT 0,
    valor_bruto      DECIMAL(12,2) NOT NULL,
    valor_desconto   DECIMAL(12,2) NOT NULL DEFAULT 0,
    preco_descontado DECIMAL(10,2) NOT NULL,
    receita_liquida  DECIMAL(12,2) NOT NULL,
    lucro            DECIMAL(12,2) NOT NULL,
    frete            DECIMAL(10,2) NOT NULL DEFAULT 0,
    avaliacao        DECIMAL(4,1),
    devolvido        INT           NOT NULL DEFAULT 0,
    CONSTRAINT pk_venda PRIMARY KEY (id_venda),
    CONSTRAINT fk_venda_calendario FOREIGN KEY (data_venda) REFERENCES calendario (data),
    CONSTRAINT fk_venda_produto FOREIGN KEY (cod_produto) REFERENCES produto (cod_produto),
    CONSTRAINT fk_venda_pais FOREIGN KEY (cod_pais) REFERENCES pais (cod_pais),
    CONSTRAINT ck_venda_qtd CHECK (quantidade > 0),
    CONSTRAINT ck_venda_devolvido CHECK (devolvido IN (0, 1))
);

CREATE INDEX ix_venda_data ON venda (data_venda);
CREATE INDEX ix_venda_produto ON venda (cod_produto);
CREATE INDEX ix_venda_pais ON venda (cod_pais);
CREATE INDEX ix_calendario_mes ON calendario (ano_mes);

CREATE TABLE stg_vendas (
    order_id         TEXT,
    order_date       TEXT,
    Eh_Data_Dobrada  TEXT,
    customer_id      TEXT,
    product_id       TEXT,
    product_category TEXT,
    product_price    TEXT,
    discount_percent TEXT,
    quantity         TEXT,
    Valor_Bruto      TEXT,
    Valor_Desconto   TEXT,
    discounted_price TEXT,
    revenue          TEXT,
    profit           TEXT,
    shipping_cost    TEXT,
    rating           TEXT,
    is_returned      TEXT,
    customer_country TEXT,
    Cod_Pais         TEXT,
    Continente       TEXT,
    traffic_source   TEXT,
    payment_method   TEXT,
    Aba_Origem       TEXT,
    Linha_Origem     TEXT
);

CREATE TABLE stg_paises (
    pais_cliente TEXT,
    Cod_padrao   TEXT,
    Continente   TEXT
);