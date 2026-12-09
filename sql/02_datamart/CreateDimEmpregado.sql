/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateDimEmpregado.sql - Dimensão empregado, SCD 2 (Tabela 9)
   Base de dados: MoreRhythm_DM
   ===================================================================== */
USE MoreRhythm_DM;
GO

-- Tabela persistente: só é criada se ainda não existir, para não perder os dados entre execuções
IF OBJECT_ID('dbo.DimEmpregado', 'U') IS NULL
BEGIN
    CREATE TABLE DimEmpregado (
        EmpregadoKey  int IDENTITY PRIMARY KEY,
        EmpregadoID   int           NOT NULL,
        Nome          varchar(30)   NOT NULL,
        Grupo         varchar(20)   NOT NULL,
        Departamento  varchar(20)   NOT NULL,
        ChefeKey      int           CONSTRAINT FK_DimEmpregado_Chefe REFERENCES DimEmpregado (EmpregadoKey),   -- NULL nos 2 empregados sem chefe
        DataInicio    date         NOT NULL,          -- data da execução que criou a versão (SCD)
        DataFim       date,                           -- NULL na versão atual
        Atual         bit          NOT NULL DEFAULT 1
    );

    -- Procurar as versões de cada empregado pela chave natural (usado na carga dos factos)
    CREATE INDEX IX_DimEmpregado_EmpregadoID ON DimEmpregado (EmpregadoID);

    SET IDENTITY_INSERT DimEmpregado ON;
    INSERT INTO DimEmpregado (EmpregadoKey, EmpregadoID, Nome, Grupo, Departamento, ChefeKey, DataInicio)
    VALUES (-1, -1, 'Desconhecido', 'Desconhecido', 'Desconhecido', NULL, '1900-01-01');
    SET IDENTITY_INSERT DimEmpregado OFF;
END
GO
