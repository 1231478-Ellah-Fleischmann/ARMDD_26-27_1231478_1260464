/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateDimFornecedor.sql - Dimensão fornecedor, SCD 2 (Tabela 8)
   Base de dados: MoreRhythm_DM
   ===================================================================== */
USE MoreRhythm_DM;
GO

-- Tabela persistente: só é criada se ainda não existir, para não perder os dados entre execuções
IF OBJECT_ID('dbo.DimFornecedor', 'U') IS NULL
BEGIN
    CREATE TABLE DimFornecedor (
        FornecedorKey   int IDENTITY PRIMARY KEY,
        FornecedorID    bigint        NOT NULL,
        Nome            varchar(55)   NOT NULL,
        NIF             varchar(20)   NOT NULL,
        CodigoPostal    varchar(12)   NOT NULL,   -- 12 e não 10: tem de caber "Desconhecido"
        Cidade          varchar(45)   NOT NULL,
        Localidade      varchar(43)   NOT NULL,
        Zona            varchar(50)   NOT NULL,
        Pais            nvarchar(50)  NOT NULL,
        TipoFornecedor  varchar(20)   NOT NULL,
        DataInicio    date         NOT NULL,          -- data da execução que criou a versão (SCD)
        DataFim       date,                           -- NULL na versão atual
        Atual         bit          NOT NULL DEFAULT 1
    );

    -- Procurar as versões de cada fornecedor pela chave natural (usado na carga dos factos)
    CREATE INDEX IX_DimFornecedor_FornecedorID ON DimFornecedor (FornecedorID);

    SET IDENTITY_INSERT DimFornecedor ON;
    INSERT INTO DimFornecedor (FornecedorKey, FornecedorID, Nome, NIF, CodigoPostal, Cidade, Localidade, Zona, Pais, TipoFornecedor, DataInicio)
    VALUES (-1, -1, 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', N'Desconhecido', 'Desconhecido', '1900-01-01');
    SET IDENTITY_INSERT DimFornecedor OFF;
END
GO
