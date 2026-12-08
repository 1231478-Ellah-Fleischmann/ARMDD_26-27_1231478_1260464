/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateRAW_employees.sql - Extração: empregados
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('RAW_employees') IS NOT NULL
    DROP TABLE RAW_employees;
GO

CREATE TABLE RAW_employees (
    number       numeric(6,0),
    name         varchar(30),
    [group]      varchar(20),
    departament  varchar(20),
    chief        numeric(6,0),
    chief_name   varchar(30),   -- nome do chefe (employees juntada consigo própria)
    changed_at   datetime2(7)
);
GO
