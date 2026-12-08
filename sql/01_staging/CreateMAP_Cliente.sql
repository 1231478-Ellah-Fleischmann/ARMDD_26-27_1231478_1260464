/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateMAP_Cliente.sql - Cliente da fonte -> grupo de duplicados (Tabela 12)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

IF OBJECT_ID('MAP_Cliente') IS NOT NULL
    DROP TABLE MAP_Cliente;
GO

-- Todos os clientes já vistos. O Nome, o NIF e o CodigoPostal servem para
-- comparar um cliente novo com os já carregados (deteção de duplicados)
CREATE TABLE MAP_Cliente (
    NumeroOrigem  numeric(10,0)  PRIMARY KEY,   -- customers.number
    ClienteID     bigint         NOT NULL,      -- menor número do grupo (= ClienteID no DM)
    Nome          varchar(55),
    NIF           varchar(20),
    CodigoPostal  varchar(12)
);
GO
