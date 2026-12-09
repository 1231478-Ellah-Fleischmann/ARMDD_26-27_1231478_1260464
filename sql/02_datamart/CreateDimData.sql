/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateDimData.sql - Dimensão data (Tabela 5)
   Só cria a tabela. As datas (2020-01-01 a 2035-12-31) vêm do ficheiro
   BD/DimData.csv, carregado pelo package 02_Dimensoes apenas quando a
   DimData ainda não tem datas (tutorial 3)
   Base de dados: MoreRhythm_DM
   ===================================================================== */
USE MoreRhythm_DM;
GO

-- Tabela persistente: só é criada se ainda não existir, para não perder os dados entre execuções
IF OBJECT_ID('dbo.DimData', 'U') IS NULL
BEGIN
    CREATE TABLE DimData (
        DataKey        int           PRIMARY KEY,   -- AAAAMMDD
        Data           date,
        Dia            tinyint,
        DiaSemana      tinyint,                     -- 1 = segunda ... 7 = domingo (ISO 8601)
        NomeDiaSemana  nvarchar(15),
        FimDeSemana    bit,
        UltimoDiaMes   bit,
        SemanaAno      tinyint,                     -- semana padrão do SQL Server (domingo a sábado)
        SemanaISO      tinyint,
        AnoSemanaISO   smallint,
        Mes            tinyint,
        NomeMes        nvarchar(10),
        Trimestre      tinyint,
        Quadrimestre   tinyint,
        Semestre       tinyint,
        Ano            smallint,
        Estacao        nvarchar(10),
        AnoEstacao     smallint
    );

    -- Membro "Desconhecido". O teste "DimData Vazia?" do package conta só as linhas com DataKey <> -1
    INSERT INTO DimData (DataKey, NomeDiaSemana)
    VALUES (-1, N'Desconhecido');
END
GO
