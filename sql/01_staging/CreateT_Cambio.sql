/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateT_Cambio.sql - Transformação: taxa de câmbio de cada moeda para cada dia
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('T_Cambio') IS NOT NULL
    DROP TABLE T_Cambio;
GO

-- Reconstruída em cada execução a partir da E_ECB: euro a 1 e, nos fins de
-- semana e feriados, a taxa do último dia útil anterior (secção 6.4)
CREATE TABLE T_Cambio (
    Data       date           NOT NULL,
    CodigoISO  char(3)        NOT NULL,
    Taxa       numeric(12,6)  NOT NULL,   -- unidades da moeda por 1 euro
    PRIMARY KEY (Data, CodigoISO)
);
GO
