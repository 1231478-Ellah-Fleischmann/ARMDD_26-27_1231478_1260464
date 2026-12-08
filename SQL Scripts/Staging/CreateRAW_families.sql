/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateRAW_families.sql - Extração: famílias
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('RAW_families') IS NOT NULL
    DROP TABLE RAW_families;
GO

CREATE TABLE RAW_families (
    reference       varchar(18),
    name            varchar(60),
    classification  varchar(20),
    changed_at      datetime2(7)
);
GO
