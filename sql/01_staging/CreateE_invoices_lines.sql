/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateE_invoices_lines.sql - Extração: linhas das faturas (Tabela 13)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('E_invoices_lines') IS NOT NULL
    DROP TABLE E_invoices_lines;
GO

CREATE TABLE E_invoices_lines (
    invoice_line_stamp_id  char(25),
    invoice_stamp_id       char(25),
    product                char(18),
    supplyer               numeric(10,0),   -- vem do produto da linha
    quantity               numeric(14,4),
    unit_price             numeric(19,6),
    line_total             numeric(19,6),
    line_vat               numeric(19,6),
    create_date       date,
    create_time       time(7),
    last_update_date  date,
    last_update_time  time(7)
);
GO
