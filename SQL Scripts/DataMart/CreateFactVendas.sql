/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateFactVendas.sql - Tabela de factos das vendas (grão: linha de fatura)
   Base de dados: MoreRhythm_DataMart
   ===================================================================== */
USE MoreRhythm_DataMart;
GO

IF OBJECT_ID('FactVendas') IS NOT NULL
    DROP TABLE FactVendas;
GO

CREATE TABLE FactVendas (
    VendaKey          bigint IDENTITY PRIMARY KEY,
    DataFaturaKey     int  NOT NULL REFERENCES DimData (DataKey),
    DataPagamentoKey  int  NOT NULL REFERENCES DimData (DataKey),
    ClienteKey        int  NOT NULL REFERENCES DimCliente (ClienteKey),
    ProdutoKey        int  NOT NULL REFERENCES DimProduto (ProdutoKey),
    FornecedorKey     int  NOT NULL REFERENCES DimFornecedor (FornecedorKey),
    EmpregadoKey      int  NOT NULL REFERENCES DimEmpregado (EmpregadoKey),
    MoedaKey          int  NOT NULL REFERENCES DimMoeda (MoedaKey),
    NumeroFatura      varchar(25)    NOT NULL,   -- dimensão degenerada
    Quantidade        numeric(14,4)  NOT NULL,
    PrecoUnitario     numeric(19,6)  NOT NULL,   -- não aditivo
    ValorProdutos     numeric(19,6)  NOT NULL,
    ValorIVA          numeric(19,6)  NOT NULL,
    ValorFrete        numeric(19,6)  NOT NULL,
    ValorSemIVA       numeric(19,6)  NOT NULL,
    ValorComIVA       numeric(19,6)  NOT NULL,
    PrecoUnitarioEUR  numeric(19,6)  NOT NULL,   -- não aditivo
    ValorProdutosEUR  numeric(19,6)  NOT NULL,
    ValorIVAEUR       numeric(19,6)  NOT NULL,
    ValorFreteEUR     numeric(19,6)  NOT NULL,
    ValorSemIVAEUR    numeric(19,6)  NOT NULL,
    ValorComIVAEUR    numeric(19,6)  NOT NULL,
    TaxaCambio        numeric(12,6)  NOT NULL    -- não aditivo
);

-- Apagar e reinserir as linhas das faturas alteradas (secção 5.2)
CREATE INDEX IX_FactVendas_NumeroFatura ON FactVendas (NumeroFatura);
GO
