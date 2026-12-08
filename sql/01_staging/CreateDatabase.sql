/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateDatabase.sql - Cria a base de dados da staging area (MoreRhythm_SA)
   Executar antes dos scripts das tabelas (a ordem destes é indiferente)
   ===================================================================== */
IF DB_ID('MoreRhythm_SA') IS NULL
    CREATE DATABASE MoreRhythm_SA COLLATE Latin1_General_CI_AS;
GO
