/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateERR_Customers.sql - Clientes rejeitados
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('ERR_Customers') IS NOT NULL
    DROP TABLE ERR_Customers;
GO

CREATE TABLE ERR_Customers (
    ErrID            int IDENTITY PRIMARY KEY,
    number           numeric(10,0),
    name             varchar(55),
    taxpayer_number  varchar(20),
    clity            varchar(43),
    zip_code         varchar(45),
    zone             numeric(5,0),
    type             varchar(20),
    segment          varchar(25),
    Reason           varchar(200)  NOT NULL,
    LoadDate         datetime2(0)  NOT NULL DEFAULT SYSDATETIME()
);
GO
