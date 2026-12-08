/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateMAP_Moeda.sql - Moeda da fonte -> código ISO (Tabela 12)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('MAP_Moeda') IS NOT NULL
    DROP TABLE MAP_Moeda;
GO

CREATE TABLE MAP_Moeda (
    MoedaOrigem  varchar(11)   PRIMARY KEY,   -- como vem em invoices.currency
    CodigoISO    char(3)       NOT NULL,
    Nome         nvarchar(50)  NOT NULL,
    Simbolo      nvarchar(5)   NOT NULL
);

-- O valor "LIBRA" é assumido, porque ainda não há vendas em libras
INSERT INTO MAP_Moeda VALUES
    ('EURO',  'EUR', N'Euro',            N'€'),
    ('LIBRA', 'GBP', N'Libra esterlina', N'£');
GO
