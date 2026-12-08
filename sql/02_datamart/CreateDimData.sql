/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateDimData.sql - Dimensão data (Tabela 5)
   Cria a tabela e preenche-a de 2020-01-01 a 2035-12-31, um dia de cada vez
   Base de dados: MoreRhythm_DM
   ===================================================================== */
USE MoreRhythm_DM;
GO

IF OBJECT_ID('DimData') IS NOT NULL
    DROP TABLE DimData;
GO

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

-- Registo "Desconhecido": só a chave, as restantes colunas ficam a NULL
INSERT INTO DimData (DataKey) VALUES (-1);
GO

-- Preencher o calendário
SET DATEFIRST 7;   -- padrão do SQL Server: a semana começa ao domingo (para a SemanaAno)

DECLARE @Data date = '2020-01-01';
DECLARE @Fim  date = '2035-12-31';
DECLARE @DiaSemana tinyint, @Mes tinyint, @Ano smallint;

WHILE @Data <= @Fim
BEGIN
    -- Com DATEFIRST 7, WEEKDAY dá 1 = domingo ... 7 = sábado.
    -- A fórmula passa para 1 = segunda ... 7 = domingo (ISO 8601)
    SET @DiaSemana = (DATEPART(WEEKDAY, @Data) + 5) % 7 + 1;
    SET @Mes = MONTH(@Data);
    SET @Ano = YEAR(@Data);

    INSERT INTO DimData (DataKey, Data, Dia, DiaSemana, NomeDiaSemana, FimDeSemana, UltimoDiaMes,
                         SemanaAno, SemanaISO, AnoSemanaISO, Mes, NomeMes, Trimestre, Quadrimestre,
                         Semestre, Ano, Estacao, AnoEstacao)
    VALUES (
        @Ano * 10000 + @Mes * 100 + DAY(@Data),
        @Data,
        DAY(@Data),
        @DiaSemana,
        CHOOSE(@DiaSemana, N'Segunda-feira', N'Terça-feira', N'Quarta-feira',
               N'Quinta-feira', N'Sexta-feira', N'Sábado', N'Domingo'),
        CASE WHEN @DiaSemana >= 6 THEN 1 ELSE 0 END,              -- sábado ou domingo
        CASE WHEN @Data = EOMONTH(@Data) THEN 1 ELSE 0 END,
        DATEPART(WEEK, @Data),                                    -- SemanaAno
        DATEPART(ISO_WEEK, @Data),                                -- SemanaISO
        YEAR(DATEADD(DAY, 4 - @DiaSemana, @Data)),                -- AnoSemanaISO: ano da quinta-feira dessa semana
        @Mes,
        CHOOSE(@Mes, N'Janeiro', N'Fevereiro', N'Março', N'Abril', N'Maio', N'Junho',
               N'Julho', N'Agosto', N'Setembro', N'Outubro', N'Novembro', N'Dezembro'),
        (@Mes - 1) / 3 + 1,                                       -- Trimestre
        (@Mes - 1) / 4 + 1,                                       -- Quadrimestre
        (@Mes - 1) / 6 + 1,                                       -- Semestre
        @Ano,
        CASE WHEN @Mes IN (12, 1, 2) THEN N'Inverno'
             WHEN @Mes IN (3, 4, 5)  THEN N'Primavera'
             WHEN @Mes IN (6, 7, 8)  THEN N'Verão'
             ELSE N'Outono' END,
        CASE WHEN @Mes = 12 THEN @Ano + 1 ELSE @Ano END           -- AnoEstacao: dezembro conta para o inverno seguinte
    );

    SET @Data = DATEADD(DAY, 1, @Data);
END;
GO
