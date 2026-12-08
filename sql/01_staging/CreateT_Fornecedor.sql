/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateTR_Suppliers.sql - Transformação: fornecedores limpos (destino DimFornecedor)
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('TR_Suppliers') IS NOT NULL
    DROP TABLE TR_Suppliers;
GO

CREATE TABLE TR_Suppliers (
    FornecedorID     bigint        PRIMARY KEY,
    Nome             varchar(55),
    NIF              varchar(20),
    CodigoPostal     varchar(12),
    Cidade           varchar(45),
    Localidade       varchar(43),
    Zona             varchar(50),
    Pais             varchar(50),
    TipoFornecedor   varchar(20),
    UltimaAlteracao  datetime2(7)
);
GO
