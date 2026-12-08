/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateE_zones.sql - Extração: zonas (Tabela 13, sem colunas de auditoria na fonte)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('E_zones') IS NOT NULL
    DROP TABLE E_zones;
GO

CREATE TABLE E_zones (
    code  numeric(5,0),
    zone  varchar(50)
);
GO
