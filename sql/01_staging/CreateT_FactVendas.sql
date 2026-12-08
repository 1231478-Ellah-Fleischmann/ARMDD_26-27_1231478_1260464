/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateTR_FactSales.sql - Transformação: linhas de fatura limpas (destino FactVendas)
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('TR_FactSales') IS NOT NULL
    DROP TABLE TR_FactSales;
GO

-- Guarda as chaves naturais; as chaves substitutas só são procuradas na carga do DM
CREATE TABLE TR_FactSales (
    LinhaID           varchar(25)   PRIMARY KEY,
    NumeroFatura      varchar(25),
    DataFatura        date,
    DataPagamento     date,
    ClienteID         bigint,
    ProdutoID         varchar(18),
    FornecedorID      bigint,
    EmpregadoID       int,
    CodigoMoeda       char(3),
    Quantidade        numeric(14,4),
    PrecoUnitario     numeric(19,6),
    ValorProdutos     numeric(19,6),
    ValorIVA          numeric(19,6),
    ValorFrete        numeric(19,6),
    ValorSemIVA       numeric(19,6),
    ValorComIVA       numeric(19,6),
    PrecoUnitarioEUR  numeric(19,6),
    ValorProdutosEUR  numeric(19,6),
    ValorIVAEUR       numeric(19,6),
    ValorFreteEUR     numeric(19,6),
    ValorSemIVAEUR    numeric(19,6),
    ValorComIVAEUR    numeric(19,6),
    TaxaCambio        numeric(12,6)
);
GO
