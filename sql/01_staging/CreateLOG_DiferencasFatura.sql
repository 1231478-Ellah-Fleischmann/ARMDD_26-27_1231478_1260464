/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateLOG_InvoiceCorrection.sql - Registo das correções aos valores das faturas (P1, P2, P3)
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('LOG_InvoiceCorrection') IS NOT NULL
    DROP TABLE LOG_InvoiceCorrection;
GO

-- CorrectionType: P1 sinal trocado, P2 total dos produtos, P3 frete
CREATE TABLE LOG_InvoiceCorrection (
    LogID               int IDENTITY PRIMARY KEY,
    CorrectionType      char(2)        NOT NULL,
    InvoiceStampID      varchar(25)    NOT NULL,
    InvoiceLineStampID  varchar(25),               -- só no P1
    FieldName           varchar(30)    NOT NULL,
    OriginalValue       numeric(19,6),
    UsedValue           numeric(19,6),
    LoadDate            datetime2(0)   NOT NULL DEFAULT SYSDATETIME()
);
GO
