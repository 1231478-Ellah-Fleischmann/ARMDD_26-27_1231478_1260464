/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateERR_Invoices.sql - Faturas rejeitadas
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('ERR_Invoices') IS NOT NULL
    DROP TABLE ERR_Invoices;
GO

-- Faturas rejeitadas por inteiro (moeda sem correspondência, linha sem IVA)
CREATE TABLE ERR_Invoices (
    ErrID             int IDENTITY PRIMARY KEY,
    invoice_stamp_id  char(25),
    invoice_date      date,
    customer          numeric(10,0),
    currency          varchar(11),
    Reason            varchar(200)  NOT NULL,
    LoadDate          datetime2(0)  NOT NULL DEFAULT SYSDATETIME()
);
GO
