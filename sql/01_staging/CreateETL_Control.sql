/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateETL_Control.sql - Data de corte de cada tabela da fonte (Tabela 1)
   Base de dados: MoreRhythm_SA
   ===================================================================== */
USE MoreRhythm_SA;
GO

-- Tabela persistente: só é criada se ainda não existir, para não perder os dados entre execuções
IF OBJECT_ID('dbo.ETL_Control', 'U') IS NULL
BEGIN
    CREATE TABLE ETL_Control (
        TableName        varchar(50)   PRIMARY KEY,
        LastExtractedAt  datetime2(7)  NOT NULL DEFAULT '0001-01-01',
        LastRunAt        datetime2(0),
        RowsExtracted    int
    );

    -- Começa em 0001-01-01, por isso a primeira execução extrai tudo
    INSERT INTO ETL_Control (TableName) VALUES
        ('customers'), ('suplliers'), ('employees'), ('products'),
        ('families'), ('invoices'), ('invoices_lines');
END
GO
