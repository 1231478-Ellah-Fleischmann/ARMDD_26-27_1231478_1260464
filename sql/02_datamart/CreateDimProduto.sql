/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateDimProduto.sql - Dimensão produto, SCD 2 (Tabela 7)
   Base de dados: MoreRhythm_DM
   ===================================================================== */
USE MoreRhythm_DM;
GO

-- Tabela persistente: só é criada se ainda não existir, para não perder os dados entre execuções
IF OBJECT_ID('dbo.DimProduto', 'U') IS NULL
BEGIN
    CREATE TABLE DimProduto (
        ProdutoKey            int IDENTITY PRIMARY KEY,
        ProdutoID             varchar(18)    NOT NULL,
        Designacao            varchar(60)    NOT NULL,
        Familia               varchar(60)    NOT NULL,
        DescricaoFamilia      varchar(60)    NOT NULL,
        ClassificacaoFamilia  varchar(20)    NOT NULL,
        Categoria             varchar(35)    NOT NULL,
        TaxaIVA               numeric(2,0),
        PrecoVendaTabela      numeric(19,6),
        CustoTabela           numeric(19,6),
        DataInicio    date         NOT NULL,          -- data da execução que criou a versão (SCD)
        DataFim       date,                           -- NULL na versão atual
        Atual         bit          NOT NULL DEFAULT 1
    );

    -- Procurar as versões de cada produto pela chave natural (usado na carga dos factos)
    CREATE INDEX IX_DimProduto_ProdutoID ON DimProduto (ProdutoID);

    SET IDENTITY_INSERT DimProduto ON;
    INSERT INTO DimProduto (ProdutoKey, ProdutoID, Designacao, Familia, DescricaoFamilia, ClassificacaoFamilia, Categoria, DataInicio)
    VALUES (-1, '-1', 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', 'Desconhecido', '1900-01-01');
    SET IDENTITY_INSERT DimProduto OFF;
END
GO
