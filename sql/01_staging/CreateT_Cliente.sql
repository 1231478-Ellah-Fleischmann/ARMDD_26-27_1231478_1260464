/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateTR_Customers.sql - Transformação: clientes limpos (destino DimCliente)
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('TR_Customers') IS NOT NULL
    DROP TABLE TR_Customers;
GO

CREATE TABLE TR_Customers (
    ClienteID        bigint        PRIMARY KEY,
    Nome             varchar(55),
    NIF              varchar(20),
    CodigoPostal     varchar(12),
    Cidade           varchar(45),
    Localidade       varchar(43),
    Zona             varchar(50),
    Pais             varchar(50),
    TipoCliente      varchar(20),
    Segmento         varchar(25),
    UltimaAlteracao  datetime2(7)
);
GO
