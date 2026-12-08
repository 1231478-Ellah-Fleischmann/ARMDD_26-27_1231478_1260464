/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateLOG_DiferencasFatura.sql - Correções feitas aos valores das faturas (Tabela 12)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('LOG_DiferencasFatura') IS NOT NULL
    DROP TABLE LOG_DiferencasFatura;
GO

-- TipoCorrecao: P1 sinal trocado, P2 total dos produtos, P3 frete (secção 3.3)
CREATE TABLE LOG_DiferencasFatura (
    LogID             int IDENTITY   PRIMARY KEY,
    TipoCorrecao      char(2)        NOT NULL,
    NumeroFatura      varchar(25)    NOT NULL,
    LinhaID           varchar(25),               -- só no P1
    Campo             varchar(30)    NOT NULL,
    ValorOriginal     numeric(19,6),
    ValorUsado        numeric(19,6),
    DataCarregamento  datetime2(0)   NOT NULL DEFAULT SYSDATETIME()
);
GO
