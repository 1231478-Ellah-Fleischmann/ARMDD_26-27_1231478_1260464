/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateTR_Products.sql - Transformação: produtos limpos (destino DimProduto)
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('TR_Products') IS NOT NULL
    DROP TABLE TR_Products;
GO

CREATE TABLE TR_Products (
    ProdutoID             varchar(18)   PRIMARY KEY,
    Designacao            varchar(60),
    Familia               varchar(60),
    DescricaoFamilia      varchar(60),
    ClassificacaoFamilia  varchar(20),
    Categoria             varchar(35),
    TaxaIVA               numeric(2,0),
    PrecoVendaTabela      numeric(19,6),
    CustoTabela           numeric(19,6),
    UltimaAlteracao       datetime2(7)
);
GO
