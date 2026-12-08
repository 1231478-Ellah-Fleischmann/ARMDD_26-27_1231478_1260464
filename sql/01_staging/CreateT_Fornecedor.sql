/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateT_Fornecedor.sql - Transformação: fornecedores (destino DimFornecedor)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('T_Fornecedor') IS NOT NULL
    DROP TABLE T_Fornecedor;
GO

CREATE TABLE T_Fornecedor (
    FornecedorID     bigint        PRIMARY KEY,
    Nome             varchar(55),
    NIF              varchar(20),
    CodigoPostal     varchar(12),   -- 12 e não 10: tem de caber "Desconhecido"
    Cidade           varchar(45),
    Localidade       varchar(43),
    Zona             varchar(50),
    Pais             nvarchar(50),
    TipoFornecedor   varchar(20),
    UltimaAlteracao  datetime2(7)
);
GO
