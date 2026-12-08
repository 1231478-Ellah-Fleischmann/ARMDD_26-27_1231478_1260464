/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateDimData.sql - Dimensão data (calendário)
   Cria a tabela e preenche-a de 2020-01-01 a 2035-12-31, um dia de cada vez
   Base de dados: MoreRhythm_DataMart
   ===================================================================== */
USE MoreRhythm_DataMart;
GO

IF OBJECT_ID('DimData') IS NOT NULL
    DROP TABLE DimData;
GO

CREATE TABLE DimData (
    DataKey        int          PRIMARY KEY,   -- AAAAMMDD
    Data           date,
    Dia            tinyint,
    DiaSemana      tinyint,                    -- 1 = segunda ... 7 = domingo
    NomeDiaSemana  varchar(15),
    FimDeSemana    bit,
    UltimoDiaMes   bit,
    SemanaISO      tinyint,
    AnoSemanaISO   smallint,
    Mes            tinyint,
    NomeMes        varchar(12),
    Trimestre      tinyint,
    Quadrimestre   tinyint,
    Semestre       tinyint,
    Ano            smallint,
    Estacao        varchar(12),
    AnoEstacao     smallint
);

INSERT INTO DimData (DataKey, NomeDiaSemana, NomeMes, Estacao)
VALUES (-1, 'Desconhecido', 'Desconhecido', 'Desconhecido');
GO

-- Preencher o calendário
SET DATEFIRST 1;   -- a semana começa à segunda-feira: 1 = segunda ... 7 = domingo

DECLARE @Data date = '2020-01-01';
DECLARE @Fim  date = '2035-12-31';
DECLARE @DiaSemana tinyint, @Mes tinyint, @Ano smallint;

WHILE @Data <= @Fim
BEGIN
    SET @DiaSemana = DATEPART(WEEKDAY, @Data);
    SET @Mes = MONTH(@Data);
    SET @Ano = YEAR(@Data);

    INSERT INTO DimData VALUES (
        @Ano * 10000 + @Mes * 100 + DAY(@Data),                   -- DataKey (AAAAMMDD)
        @Data,                                                     -- Data
        DAY(@Data),                                                -- Dia
        @DiaSemana,                                                -- DiaSemana
        CHOOSE(@DiaSemana, 'Segunda-feira', 'Terça-feira', 'Quarta-feira',
               'Quinta-feira', 'Sexta-feira', 'Sábado', 'Domingo'),  -- NomeDiaSemana
        CASE WHEN @DiaSemana >= 6 THEN 1 ELSE 0 END,               -- FimDeSemana
        CASE WHEN @Data = EOMONTH(@Data) THEN 1 ELSE 0 END,        -- UltimoDiaMes
        DATEPART(ISO_WEEK, @Data),                                 -- SemanaISO
        YEAR(DATEADD(DAY, 4 - @DiaSemana, @Data)),                 -- AnoSemanaISO: ano da quinta-feira dessa semana
        @Mes,                                                      -- Mes
        CHOOSE(@Mes, 'Janeiro', 'Fevereiro', 'Março', 'Abril', 'Maio', 'Junho',
               'Julho', 'Agosto', 'Setembro', 'Outubro', 'Novembro', 'Dezembro'),  -- NomeMes
        (@Mes - 1) / 3 + 1,                                        -- Trimestre
        (@Mes - 1) / 4 + 1,                                        -- Quadrimestre
        (@Mes - 1) / 6 + 1,                                        -- Semestre
        @Ano,                                                      -- Ano
        CASE WHEN @Mes IN (12, 1, 2) THEN 'Inverno'
             WHEN @Mes IN (3, 4, 5)  THEN 'Primavera'
             WHEN @Mes IN (6, 7, 8)  THEN 'Verão'
             ELSE 'Outono' END,                                    -- Estacao
        CASE WHEN @Mes = 12 THEN @Ano + 1 ELSE @Ano END            -- AnoEstacao: dezembro conta para o inverno seguinte
    );

    SET @Data = DATEADD(DAY, 1, @Data);
END;

PRINT 'DimData preenchida.';
