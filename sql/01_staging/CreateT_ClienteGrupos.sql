/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateT_ClienteGrupos.sql - Resultado da deteção de duplicados de clientes
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('T_ClienteGrupos') IS NOT NULL
    DROP TABLE T_ClienteGrupos;
GO

CREATE TABLE T_ClienteGrupos (
    Numero             bigint,
    Nome               varchar(55),
    NIF                varchar(20),
    CodigoPostal       varchar(12),
    Cidade             varchar(45),
    Localidade         varchar(43),
    Zona               varchar(50),
    Pais               nvarchar(50),
    TipoCliente        varchar(20),
    Segmento           varchar(25),
    ClienteIDExistente bigint,   -- preenchido pelo Lookup / Fuzzy Lookup (duplicado de um cliente já existente)
    _key_in            int,      -- preenchido pelo Fuzzy Grouping
    _key_out           int,      -- _key_in do sobrevivente do grupo
    _Similarity        real
);
GO