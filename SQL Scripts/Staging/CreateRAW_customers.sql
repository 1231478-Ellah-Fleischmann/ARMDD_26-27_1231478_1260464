/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateRAW_customers.sql - Extração: clientes
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('RAW_customers') IS NOT NULL
    DROP TABLE RAW_customers;
GO

CREATE TABLE RAW_customers (
    number           numeric(10,0),
    name             varchar(55),
    taxpayer_number  varchar(20),
    clity            varchar(43),
    zip_code         varchar(45),
    zone             numeric(5,0),
    type             varchar(20),
    segment          varchar(25),
    changed_at       datetime2(7)
);
GO
