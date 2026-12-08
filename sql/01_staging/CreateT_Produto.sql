/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateT_Produto.sql - Transformação: produtos (destino DimProduto)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('T_Produto') IS NOT NULL
    DROP TABLE T_Produto;
GO

CREATE TABLE T_Produto (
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
