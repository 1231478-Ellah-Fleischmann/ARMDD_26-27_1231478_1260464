/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateDatabase.sql - Cria a base de dados do Data Mart

   Ordem de execução dos scripts das tabelas:
     1. CreateDatabase.sql (este)
     2. CreateDimData, CreateDimCliente, CreateDimProduto, CreateDimFornecedor,
        CreateDimEmpregado, CreateDimMoeda
     3. CreateFactVendas (por último, porque aponta para as dimensões)
   ===================================================================== */
IF DB_ID('MoreRhythm_DataMart') IS NULL
    CREATE DATABASE MoreRhythm_DataMart COLLATE Latin1_General_CI_AS;
GO
USE MoreRhythm_DataMart;
GO

-- A FactVendas tem chaves estrangeiras para as dimensões: enquanto existir,
-- as dimensões não podem ser apagadas e recriadas. É recriada no fim por CreateFactVendas.sql
IF OBJECT_ID('FactVendas') IS NOT NULL
    DROP TABLE FactVendas;
GO
