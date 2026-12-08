/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateT_Cliente.sql - Transformação: clientes, já sem duplicados (destino DimCliente)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('T_Cliente') IS NOT NULL
    DROP TABLE T_Cliente;
GO

CREATE TABLE T_Cliente (
    ClienteID        bigint        PRIMARY KEY,
    Nome             varchar(55),
    NIF              varchar(20),
    CodigoPostal     varchar(12),   -- 12 e não 10: tem de caber "Desconhecido"
    Cidade           varchar(45),
    Localidade       varchar(43),
    Zona             varchar(50),
    Pais             nvarchar(50),
    TipoCliente      varchar(20),
    Segmento         varchar(25),
    UltimaAlteracao  datetime2(7)   -- início de validade de uma nova versão (SCD 2)
);
GO
