/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateERR_Faturas.sql - Faturas rejeitadas por inteiro (Tabela 12)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('ERR_Faturas') IS NOT NULL
    DROP TABLE ERR_Faturas;
GO

-- Moeda sem correspondência na MAP_Moeda ou linha sem IVA
CREATE TABLE ERR_Faturas (
    ErroID            int IDENTITY   PRIMARY KEY,
    invoice_stamp_id  char(25),
    invoice_date      date,
    customer          numeric(10,0),
    currency          varchar(11),
    Motivo            varchar(200)   NOT NULL,
    DataCarregamento  datetime2(0)   NOT NULL DEFAULT SYSDATETIME()
);
GO
