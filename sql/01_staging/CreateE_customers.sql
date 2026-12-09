/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateE_customers.sql - Extração: clientes (Tabela 13)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('E_customers') IS NOT NULL
    DROP TABLE E_customers;
GO

CREATE TABLE E_customers (
    number            numeric(10,0),
    name              varchar(55),
    taxpayer_number   varchar(20),
    clity             varchar(43),
    zip_code          varchar(45),
    zone              numeric(5,0),
    type              varchar(20),
    segment           varchar(25),
    create_date       date,
    create_time       time(7),
    last_update_date  date,
    last_update_time  time(7)
);
GO
