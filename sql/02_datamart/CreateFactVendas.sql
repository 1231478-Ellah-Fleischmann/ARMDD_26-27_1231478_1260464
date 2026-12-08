/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateFactVendas.sql - Tabela de factos das vendas, uma linha por linha de fatura (Tabela 4)
   Base de dados: MoreRhythm_DM
   ===================================================================== */
USE MoreRhythm_DM;
GO

IF OBJECT_ID('FactVendas') IS NOT NULL
    DROP TABLE FactVendas;
GO

CREATE TABLE FactVendas (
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
    TaxaCambio        numeric(12,6)  NOT NULL,   -- não aditivo

    -- Chave primária = grão (linha de fatura). Como começa pelo NumeroFatura,
    -- também serve para apagar e reinserir as linhas das faturas alteradas
    PRIMARY KEY (NumeroFatura, ProdutoKey)
);

-- Índices nas chaves estrangeiras mais usadas nas consultas
CREATE INDEX IX_FactVendas_DataFaturaKey ON FactVendas (DataFaturaKey);
CREATE INDEX IX_FactVendas_ClienteKey    ON FactVendas (ClienteKey);
GO
