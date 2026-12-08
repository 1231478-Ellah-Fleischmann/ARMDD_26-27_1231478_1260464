/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateAUX_ExchangeRate.sql - Taxa de câmbio de cada moeda para cada dia
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('AUX_ExchangeRate') IS NOT NULL
    DROP TABLE AUX_ExchangeRate;
GO

-- Unidades da moeda por 1 euro, para todos os dias do calendário
CREATE TABLE AUX_ExchangeRate (
    ISOCode  char(3)        NOT NULL,
    [Date]   date           NOT NULL,
    Rate     numeric(12,6)  NOT NULL,
    PRIMARY KEY (ISOCode, [Date])
);
GO
