/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateDimMoeda.sql - Dimensão moeda, sem histórico (Tabela 10)
   Base de dados: MoreRhythm_DM
   ===================================================================== */
USE MoreRhythm_DM;
GO

-- Tabela persistente: só é criada se ainda não existir, para não perder os dados entre execuções
IF OBJECT_ID('dbo.DimMoeda', 'U') IS NULL
BEGIN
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
END
GO
