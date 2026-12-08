/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateERR_Clientes.sql - Clientes rejeitados: os clientes internos (Tabela 12)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('ERR_Clientes') IS NOT NULL
    DROP TABLE ERR_Clientes;
GO

CREATE TABLE ERR_Clientes (
    ErroID            int IDENTITY   PRIMARY KEY,
    number            numeric(10,0),
    name              varchar(55),
    taxpayer_number   varchar(20),
    clity             varchar(43),
    zip_code          varchar(45),
    zone              numeric(5,0),
    type              varchar(20),
    segment           varchar(25),
    Motivo            varchar(200)   NOT NULL,
    DataCarregamento  datetime2(0)   NOT NULL DEFAULT SYSDATETIME()
);
GO
