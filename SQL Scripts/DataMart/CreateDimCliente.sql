/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateDimCliente.sql - Dimensão cliente (SCD 2)
   Base de dados: MoreRhythm_DataMart
   ===================================================================== */
USE MoreRhythm_DataMart;
GO

IF OBJECT_ID('DimCliente') IS NOT NULL
    DROP TABLE DimCliente;
GO

CREATE TABLE DimCliente (
    ClienteKey    int IDENTITY PRIMARY KEY,
    ClienteID     bigint       NOT NULL,
    Nome          varchar(55)  NOT NULL,
    NIF           varchar(20)  NOT NULL,
    CodigoPostal  varchar(12)  NOT NULL,
    Cidade        varchar(45)  NOT NULL,
    Localidade    varchar(43)  NOT NULL,
    Zona          varchar(50)  NOT NULL,
    Pais          varchar(50)  NOT NULL,
    TipoCliente   varchar(20)  NOT NULL,
    Segmento      varchar(25)  NOT NULL,
    DataInicio    date         NOT NULL,
    DataFim       date         NOT NULL DEFAULT '9999-12-31',
    Atual         bit          NOT NULL DEFAULT 1
);

-- Procurar as versões de cada cliente pela chave natural (usado na carga dos factos)
CREATE INDEX IX_DimCliente_ClienteID ON DimCliente (ClienteID);

SET IDENTITY_INSERT DimCliente ON;
INSERT INTO DimCliente (ClienteKey, ClienteID, Nome, NIF, CodigoPostal, Cidade, Localidade, Zona, Pais, TipoCliente, Segmento, DataInicio)
VALUES (-1, -1, 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', '1900-01-01');
SET IDENTITY_INSERT DimCliente OFF;
GO
