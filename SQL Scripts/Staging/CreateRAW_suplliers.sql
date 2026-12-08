/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateRAW_suplliers.sql - Extração: fornecedores
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('RAW_suplliers') IS NOT NULL
    DROP TABLE RAW_suplliers;
GO

CREATE TABLE RAW_suplliers (
    number           numeric(10,0),
    name             varchar(55),
    taxpayer_number  varchar(20),
    city             varchar(43),
    zip_code         varchar(45),
    zone             numeric(5,0),
    type             varchar(20),
    nationality      varchar(20),
    changed_at       datetime2(7)
);
GO
