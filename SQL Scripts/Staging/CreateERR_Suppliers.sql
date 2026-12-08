/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateERR_Suppliers.sql - Fornecedores rejeitados
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('ERR_Suppliers') IS NOT NULL
    DROP TABLE ERR_Suppliers;
GO

CREATE TABLE ERR_Suppliers (
    ErrID            int IDENTITY PRIMARY KEY,
    number           numeric(10,0),
    name             varchar(55),
    taxpayer_number  varchar(20),
    city             varchar(43),
    zip_code         varchar(45),
    zone             numeric(5,0),
    type             varchar(20),
    nationality      varchar(20),
    Reason           varchar(200)  NOT NULL,
    LoadDate         datetime2(0)  NOT NULL DEFAULT SYSDATETIME()
);
GO
