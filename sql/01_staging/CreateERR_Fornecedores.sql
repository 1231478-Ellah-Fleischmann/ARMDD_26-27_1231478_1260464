/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateERR_Fornecedores.sql - Fornecedores rejeitados: os fornecedores técnicos (Tabela 12)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('ERR_Fornecedores') IS NOT NULL
    DROP TABLE ERR_Fornecedores;
GO

CREATE TABLE ERR_Fornecedores (
    ErroID            int IDENTITY   PRIMARY KEY,
    number            numeric(10,0),
    name              varchar(55),
    taxpayer_number   varchar(20),
    city              varchar(43),
    zip_code          varchar(45),
    zone              numeric(5,0),
    type              varchar(20),
    nationality       varchar(20),
    Motivo            varchar(200)   NOT NULL,
    DataCarregamento  datetime2(0)   NOT NULL DEFAULT SYSDATETIME()
);
GO
