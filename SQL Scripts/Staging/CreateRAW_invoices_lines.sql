/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateRAW_invoices_lines.sql - Extração: linhas das faturas
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('RAW_invoices_lines') IS NOT NULL
    DROP TABLE RAW_invoices_lines;
GO

CREATE TABLE RAW_invoices_lines (
    invoice_line_stamp_id  char(25),
    invoice_stamp_id       char(25),
    product                char(18),
    supplyer               numeric(10,0),   -- vem do produto da linha
    quantity               numeric(14,4),
    unit_price             numeric(19,6),
    line_total             numeric(19,6),
    line_vat               numeric(19,6),
    changed_at             datetime2(7)
);
GO
