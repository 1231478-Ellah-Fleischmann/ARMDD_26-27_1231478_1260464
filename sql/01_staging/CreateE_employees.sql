/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateE_employees.sql - Extração: empregados (Tabela 13)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('E_employees') IS NOT NULL
    DROP TABLE E_employees;
GO

CREATE TABLE E_employees (
    number            numeric(6,0),
    name              varchar(30),
    [group]           varchar(20),
    departament       varchar(20),
    chief             numeric(6,0),
    create_date       date,
    create_time       time(7),
    last_update_date  date,
    last_update_time  time(7)
);
GO
