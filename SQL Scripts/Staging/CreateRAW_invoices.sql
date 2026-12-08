/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateRAW_invoices.sql - Extração: cabeçalhos das faturas
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('RAW_invoices') IS NOT NULL
    DROP TABLE RAW_invoices;
GO

CREATE TABLE RAW_invoices (
    invoice_stamp_id  char(25),
    invoice_date      date,
    payment_date      date,
    customer          numeric(10,0),
    employee          numeric(6,0),
    currency          varchar(11),
    products_total    numeric(19,6),
    shipping_cost     numeric(19,6),   -- só para registar o valor original no P3
    total_for_vat     numeric(19,6),
    changed_at        datetime2(7)
);
GO
