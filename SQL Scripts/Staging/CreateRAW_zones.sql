/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateRAW_zones.sql - Extração: zonas
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('RAW_zones') IS NOT NULL
    DROP TABLE RAW_zones;
GO

CREATE TABLE RAW_zones (
    code  numeric(5,0),
    zone  varchar(50)
);
GO
