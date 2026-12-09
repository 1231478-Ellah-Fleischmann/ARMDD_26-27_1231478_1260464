/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateE_invoices.sql - Extração: cabeçalhos das faturas (Tabela 13)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('E_invoices') IS NOT NULL
    DROP TABLE E_invoices;
GO

CREATE TABLE E_invoices (
    invoice_stamp_id  char(25),
    invoice_date      date,
    payment_date      date,
    customer          numeric(10,0),
    employee          numeric(6,0),
    currency          varchar(11),
    products_total    numeric(19,6),
    shipping_cost     numeric(19,6),   -- só para registar o valor original no P3
    total_for_vat     numeric(19,6),
    create_date       date,
    create_time       time(7),
    last_update_date  date,
    last_update_time  time(7)
);
GO
