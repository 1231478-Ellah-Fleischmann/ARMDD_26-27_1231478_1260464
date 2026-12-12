/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateFactVendas.sql - Tabela de factos das vendas, uma linha por linha de fatura (Tabela 4)
   Base de dados: MoreRhythm_DM
   ===================================================================== */
USE MoreRhythm_DM;
GO

-- Tabela persistente: só é criada se ainda não existir, para não perder os dados entre execuções.
-- As FKs têm nome porque o package 03_Factos as remove antes do carregamento e as recria no fim (tutorial 6).
IF OBJECT_ID('dbo.FactVendas', 'U') IS NULL
BEGIN
    CREATE TABLE FactVendas (
        DataFaturaKey     int  NOT NULL CONSTRAINT FK_FactVendas_DataFatura REFERENCES DimData (DataKey),
        DataPagamentoKey  int  NOT NULL CONSTRAINT FK_FactVendas_DataPagamento REFERENCES DimData (DataKey),
        ClienteKey        int  NOT NULL CONSTRAINT FK_FactVendas_Cliente REFERENCES DimCliente (ClienteKey),
        ProdutoKey        int  NOT NULL CONSTRAINT FK_FactVendas_Produto REFERENCES DimProduto (ProdutoKey),
        FornecedorKey     int  NOT NULL CONSTRAINT FK_FactVendas_Fornecedor REFERENCES DimFornecedor (FornecedorKey),
        EmpregadoKey      int  NOT NULL CONSTRAINT FK_FactVendas_Empregado REFERENCES DimEmpregado (EmpregadoKey),
        MoedaKey          int  NOT NULL CONSTRAINT FK_FactVendas_Moeda REFERENCES DimMoeda (MoedaKey),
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

        -- Chave primária = grão (linha de fatura). No carregamento distingue as linhas novas (inseridas)
        -- das já existentes (atualizadas só quando algum valor mudou)
        CONSTRAINT PK_FactVendas PRIMARY KEY (NumeroFatura, ProdutoKey)
    );

    -- Índices nas chaves estrangeiras mais usadas nas consultas
    CREATE INDEX IX_FactVendas_DataFaturaKey ON FactVendas (DataFaturaKey);
    CREATE INDEX IX_FactVendas_ClienteKey    ON FactVendas (ClienteKey);
END
GO
