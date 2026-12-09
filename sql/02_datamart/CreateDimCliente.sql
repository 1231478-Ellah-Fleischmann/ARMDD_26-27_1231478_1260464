/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateDimCliente.sql - Dimensão cliente, SCD 2 (Tabela 6)
   Base de dados: MoreRhythm_DM
   ===================================================================== */
USE MoreRhythm_DM;
GO

-- Tabela persistente: só é criada se ainda não existir, para não perder os dados entre execuções
IF OBJECT_ID('dbo.DimCliente', 'U') IS NULL
BEGIN
    CREATE TABLE DimCliente (
        ClienteKey    int IDENTITY PRIMARY KEY,
        ClienteID     bigint        NOT NULL,     -- menor número do grupo de duplicados
        Nome          varchar(55)   NOT NULL,
        NIF           varchar(20)   NOT NULL,
        CodigoPostal  varchar(12)   NOT NULL,   -- 12 e não 10: tem de caber "Desconhecido"
        Cidade        varchar(45)   NOT NULL,
        Localidade    varchar(43)   NOT NULL,
        Zona          varchar(50)   NOT NULL,
        Pais          nvarchar(50)  NOT NULL,
        TipoCliente   varchar(20)   NOT NULL,
        Segmento      varchar(25)   NOT NULL,
        DataInicio    date         NOT NULL,          -- data da execução que criou a versão (SCD)
        DataFim       date,                           -- NULL na versão atual
        Atual         bit          NOT NULL DEFAULT 1
    );

    -- Procurar as versões de cada cliente pela chave natural (usado na carga dos factos)
    CREATE INDEX IX_DimCliente_ClienteID ON DimCliente (ClienteID);

    SET IDENTITY_INSERT DimCliente ON;
    INSERT INTO DimCliente (ClienteKey, ClienteID, Nome, NIF, CodigoPostal, Cidade, Localidade, Zona, Pais, TipoCliente, Segmento, DataInicio)
    VALUES (-1, -1, 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', N'Desconhecido', 'Desconhecido', 'Desconhecido', '1900-01-01');
    SET IDENTITY_INSERT DimCliente OFF;
END
GO
