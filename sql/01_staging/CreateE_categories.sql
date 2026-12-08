/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateE_categories.sql - Extração: categorias (Tabela 13, sem colunas de auditoria na fonte)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('E_categories') IS NOT NULL
    DROP TABLE E_categories;
GO

CREATE TABLE E_categories (
    Code      int,
    Category  varchar(35)
);
GO
