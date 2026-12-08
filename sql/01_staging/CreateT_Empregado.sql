/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateT_Empregado.sql - Transformação: empregados (destino DimEmpregado)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('T_Empregado') IS NOT NULL
    DROP TABLE T_Empregado;
GO

CREATE TABLE T_Empregado (
    EmpregadoID      int           PRIMARY KEY,
    Nome             varchar(30),
    Grupo            varchar(20),
    Departamento     varchar(20),
    ChefeID          int,           -- employees.chief; a ChefeKey é procurada na carga da DimEmpregado
    UltimaAlteracao  datetime2(7)
);
GO
