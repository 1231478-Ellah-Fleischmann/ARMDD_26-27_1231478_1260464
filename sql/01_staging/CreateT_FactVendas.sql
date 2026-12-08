/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateT_FactVendas.sql - Transformação: linhas de fatura (destino FactVendas)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('T_FactVendas') IS NOT NULL
    DROP TABLE T_FactVendas;
GO

-- Guarda as chaves naturais; as chaves substitutas só são procuradas na carga do DM
CREATE TABLE T_FactVendas (
    LinhaID           varchar(25)   PRIMARY KEY,   -- invoice_line_stamp_id
    NumeroFatura      varchar(25),
    DataFatura        date,
    DataPagamento     date,
    ClienteID         bigint,                      -- já convertido pela MAP_Cliente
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
