/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateE_products.sql - Extração: produtos (Tabela 13)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('E_products') IS NOT NULL
    DROP TABLE E_products;
GO

CREATE TABLE E_products (
    reference           char(18),
    designation         char(60),
    family              varchar(18),
    category            int,
    classification      varchar(20),
    vat_rate            numeric(2,0),
    current_sell_price  numeric(19,6),
    last_cost_price     numeric(19,6),
    create_date       date,
    create_time       time(7),
    last_update_date  date,
    last_update_time  time(7)
);
GO
