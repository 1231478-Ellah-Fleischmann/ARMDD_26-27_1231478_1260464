/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateDimFornecedor.sql - Dimensão fornecedor (SCD 2)
   Base de dados: MoreRhythm_DataMart
   ===================================================================== */
USE MoreRhythm_DataMart;
GO

IF OBJECT_ID('DimFornecedor') IS NOT NULL
    DROP TABLE DimFornecedor;
GO

CREATE TABLE DimFornecedor (
    FornecedorKey   int IDENTITY PRIMARY KEY,
    FornecedorID    bigint       NOT NULL,
    Nome            varchar(55)  NOT NULL,
    NIF             varchar(20)  NOT NULL,
    CodigoPostal    varchar(12)  NOT NULL,
    Cidade          varchar(45)  NOT NULL,
    Localidade      varchar(43)  NOT NULL,
    Zona            varchar(50)  NOT NULL,
    Pais            varchar(50)  NOT NULL,
    TipoFornecedor  varchar(20)  NOT NULL,
    DataInicio      date         NOT NULL,
    DataFim         date         NOT NULL DEFAULT '9999-12-31',
    Atual           bit          NOT NULL DEFAULT 1
);

-- Procurar as versões de cada fornecedor pela chave natural (usado na carga dos factos)
CREATE INDEX IX_DimFornecedor_FornecedorID ON DimFornecedor (FornecedorID);

SET IDENTITY_INSERT DimFornecedor ON;
INSERT INTO DimFornecedor (FornecedorKey, FornecedorID, Nome, NIF, CodigoPostal, Cidade, Localidade, Zona, Pais, TipoFornecedor, DataInicio)
VALUES (-1, -1, 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', '1900-01-01');
SET IDENTITY_INSERT DimFornecedor OFF;
GO
