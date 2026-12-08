/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateRAW_ECB.sql - Extração: CSV das taxas de câmbio do BCE
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('RAW_ECB') IS NOT NULL
    DROP TABLE RAW_ECB;
GO

-- CSV do BCE, em texto (até 2012 os feriados vêm sem valor)
CREATE TABLE RAW_ECB (
    Currency     char(3),       -- acrescentada no data flow (GBP)
    [DATE]       varchar(10),
    TIME_PERIOD  varchar(20),
    Value        varchar(20)
);
GO
