/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateE_ECB.sql - Extração: CSV das taxas de câmbio do BCE (Tabela 13)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('E_ECB') IS NOT NULL
    DROP TABLE E_ECB;
GO

-- O Value fica em texto, porque até 2012 os feriados vêm sem valor
CREATE TABLE E_ECB (
    Currency     char(3),       -- acrescentada no data flow (GBP)
    [DATE]       varchar(10),
    TIME_PERIOD  varchar(20),
    Value        varchar(20)
);
GO
