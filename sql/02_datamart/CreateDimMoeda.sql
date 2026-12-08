/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateDimMoeda.sql - Dimensão moeda, sem histórico (Tabela 10)
   Base de dados: MoreRhythm_DM
   ===================================================================== */
USE MoreRhythm_DM;
GO

IF OBJECT_ID('DimMoeda') IS NOT NULL
    DROP TABLE DimMoeda;
GO

CREATE TABLE DimMoeda (
    MoedaKey   int IDENTITY PRIMARY KEY,
    CodigoISO  char(3)       NOT NULL,
    Nome       nvarchar(50)  NOT NULL,
    Simbolo    nvarchar(5)   NOT NULL
);

SET IDENTITY_INSERT DimMoeda ON;
INSERT INTO DimMoeda (MoedaKey, CodigoISO, Nome, Simbolo)
VALUES (-1, '---', N'Desconhecido', N'?');
SET IDENTITY_INSERT DimMoeda OFF;
GO
