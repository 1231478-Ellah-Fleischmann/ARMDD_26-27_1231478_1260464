/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateTR_Employees.sql - Transformação: empregados limpos (destino DimEmpregado)
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('TR_Employees') IS NOT NULL
    DROP TABLE TR_Employees;
GO

CREATE TABLE TR_Employees (
    EmpregadoID      int           PRIMARY KEY,
    Nome             varchar(30),
    Grupo            varchar(20),
    Departamento     varchar(20),
    Chefe            varchar(30),
    UltimaAlteracao  datetime2(7)
);
GO
