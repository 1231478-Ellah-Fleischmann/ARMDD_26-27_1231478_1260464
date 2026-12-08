/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateRAW_products.sql - Extração: produtos
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('RAW_products') IS NOT NULL
    DROP TABLE RAW_products;
GO

CREATE TABLE RAW_products (
    reference           char(18),
    designation         char(60),
    family              varchar(18),
    category            int,
    classification      varchar(20),
    supplyer            numeric(10,0),
    vat_rate            numeric(2,0),
    current_sell_price  numeric(19,6),
    last_cost_price     numeric(19,6),
    changed_at          datetime2(7)
);
GO
