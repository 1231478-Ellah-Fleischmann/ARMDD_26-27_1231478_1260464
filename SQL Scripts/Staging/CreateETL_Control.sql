/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   CreateETL_Control.sql - Marca d'água de cada tabela da fonte (carga incremental)
   Base de dados: MoreRhythm_StagingArea
   ===================================================================== */
USE MoreRhythm_StagingArea;
GO

IF OBJECT_ID('ETL_Control') IS NOT NULL
    DROP TABLE ETL_Control;
GO

CREATE TABLE ETL_Control (
    TableName        varchar(50)   PRIMARY KEY,
    LastExtractedAt  datetime2(7)  NOT NULL DEFAULT '0001-01-01',
    LastRunAt        datetime2(0)  NULL,
    RowsExtracted    int           NULL
);

-- Começa em 0001-01-01, por isso a primeira execução extrai tudo
INSERT INTO ETL_Control (TableName) VALUES
    ('customers'), ('suplliers'), ('employees'), ('products'),
    ('families'), ('invoices'), ('invoices_lines');
GO
