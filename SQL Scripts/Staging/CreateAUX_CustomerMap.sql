/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateAUX_CustomerMap.sql - Correspondência cliente da fonte -> grupo de duplicados
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('AUX_CustomerMap') IS NOT NULL
    DROP TABLE AUX_CustomerMap;
GO

-- Cada cliente da fonte -> número do seu grupo de duplicados (= ClienteID no DM)
CREATE TABLE AUX_CustomerMap (
    SourceNumber    numeric(10,0)  PRIMARY KEY,
    CustomerID      bigint         NOT NULL,
    TaxpayerNumber  varchar(20),
    ZipCode         varchar(12)
);
GO
