/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateDimMoeda.sql - Dimensão moeda
   Base de dados: MoreRhythm_DataMart
   ===================================================================== */
USE MoreRhythm_DataMart;
GO

IF OBJECT_ID('DimMoeda') IS NOT NULL
    DROP TABLE DimMoeda;
GO

CREATE TABLE DimMoeda (
    MoedaKey   int IDENTITY PRIMARY KEY,
    CodigoISO  char(3)      NOT NULL,
    Nome       varchar(50)  NOT NULL,
    Simbolo    varchar(5)   NOT NULL
);

SET IDENTITY_INSERT DimMoeda ON;
INSERT INTO DimMoeda (MoedaKey, CodigoISO, Nome, Simbolo)
VALUES (-1, '---', 'Desconhecido', '?');
SET IDENTITY_INSERT DimMoeda OFF;
GO
