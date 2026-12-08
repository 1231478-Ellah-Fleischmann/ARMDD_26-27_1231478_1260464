/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateDimEmpregado.sql - Dimensão empregado (SCD 2)
   Base de dados: MoreRhythm_DataMart
   ===================================================================== */
USE MoreRhythm_DataMart;
GO

IF OBJECT_ID('DimEmpregado') IS NOT NULL
    DROP TABLE DimEmpregado;
GO

CREATE TABLE DimEmpregado (
    EmpregadoKey  int IDENTITY PRIMARY KEY,
    EmpregadoID   int          NOT NULL,
    Nome          varchar(30)  NOT NULL,
    Grupo         varchar(20)  NOT NULL,
    Departamento  varchar(20)  NOT NULL,
    Chefe         varchar(30)  NOT NULL,   -- "Sem chefe" quando não tem
    DataInicio    date         NOT NULL,
    DataFim       date         NOT NULL DEFAULT '9999-12-31',
    Atual         bit          NOT NULL DEFAULT 1
);

-- Procurar as versões de cada empregado pela chave natural (usado na carga dos factos)
CREATE INDEX IX_DimEmpregado_EmpregadoID ON DimEmpregado (EmpregadoID);

SET IDENTITY_INSERT DimEmpregado ON;
INSERT INTO DimEmpregado (EmpregadoKey, EmpregadoID, Nome, Grupo, Departamento, Chefe, DataInicio)
VALUES (-1, -1, 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', '1900-01-01');
SET IDENTITY_INSERT DimEmpregado OFF;
GO
