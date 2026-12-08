/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateRAW_categories.sql - Extração: categorias
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('RAW_categories') IS NOT NULL
    DROP TABLE RAW_categories;
GO

CREATE TABLE RAW_categories (
    Code      int,
    Category  varchar(35)
);
GO
