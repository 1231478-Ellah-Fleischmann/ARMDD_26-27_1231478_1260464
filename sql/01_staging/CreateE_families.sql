/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateE_families.sql - Extração: famílias (Tabela 13)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('E_families') IS NOT NULL
    DROP TABLE E_families;
GO

CREATE TABLE E_families (
    reference         varchar(18),
    name              varchar(60),
    classification    varchar(20),
    create_date       date,
    create_time       time(7),
    last_update_date  date,
    last_update_time  time(7)
);
GO
