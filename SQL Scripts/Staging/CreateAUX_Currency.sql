/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateAUX_Currency.sql - Moedas (EURO -> EUR, LIBRA -> GBP)
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('AUX_Currency') IS NOT NULL
    DROP TABLE AUX_Currency;
GO

CREATE TABLE AUX_Currency (
    SourceCurrency  varchar(11)  PRIMARY KEY,
    ISOCode         char(3)      NOT NULL,
    Name            varchar(50)  NOT NULL,
    Symbol          varchar(5)   NOT NULL
);

-- "LIBRA" é assumido: ainda não há vendas em libras (secção 6.2)
INSERT INTO AUX_Currency VALUES
    ('EURO',  'EUR', 'Euro',            N'€'),
    ('LIBRA', 'GBP', 'Libra esterlina', N'£');
GO
