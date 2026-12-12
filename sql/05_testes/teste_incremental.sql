/* =====================================================================
   ARMDD 2026/2027 - More Rhythm, SA
   teste_incremental.sql - Teste da execução incremental (secção 9.2)
   Executar no SSMS, um bloco de cada vez (selecionar o bloco e F5).
   Teste gerado com ajuda de LLM. 
   ===================================================================== */

/* ---------------------------------------------------------------------
   BLOCO 1 - Backup da BD fonte (para repor no fim)
   --------------------------------------------------------------------- */
BACKUP DATABASE MoreRhythm TO DISK = 'MoreRhythm_antes_teste_incremental.bak' WITH INIT, COPY_ONLY;
GO

/* ---------------------------------------------------------------------
   BLOCO 2 - Estado ANTES (tirar print do resultado)
   --------------------------------------------------------------------- */
-- Cliente 3: SCD tipo 2 na Zona
SELECT ClienteKey, ClienteID, Nome, Zona, DataInicio, DataFim, Atual
FROM MoreRhythm_DM.dbo.DimCliente WHERE ClienteID = 3;

-- Produto A001: SCD tipo 1 na Designacao
SELECT ProdutoKey, ProdutoID, Designacao, DataInicio, DataFim, Atual
FROM MoreRhythm_DM.dbo.DimProduto WHERE ProdutoID = 'A001';

-- Linhas da fatura que vai ser alterada
SELECT f.NumeroFatura, p.ProdutoID, f.Quantidade, f.ValorProdutos, f.ValorIVA, f.ValorFrete
FROM MoreRhythm_DM.dbo.FactVendas f
JOIN MoreRhythm_DM.dbo.DimProduto p ON p.ProdutoKey = f.ProdutoKey
WHERE f.NumeroFatura = 'ADM06013159066,541488606'
ORDER BY p.ProdutoID;

SELECT COUNT(*) AS LinhasFactVendas FROM MoreRhythm_DM.dbo.FactVendas;
GO

/* ---------------------------------------------------------------------
   BLOCO 3 - Alterações na fonte (com a data de alteração atual)
   --------------------------------------------------------------------- */
USE MoreRhythm;
GO
DECLARE @d date = CAST(SYSDATETIME() AS date), @t time(7) = CAST(SYSDATETIME() AS time(7));

-- 1) Cliente 3 muda da zona Centro (2) para Norte (1)  -> nova versão na DimCliente (SCD 2)
UPDATE customers SET zone = 1, last_update_date = @d, last_update_time = @t
WHERE number = 3;

-- 2) Produto A001 muda de designação  -> atualizado em todas as versões (SCD 1)
UPDATE products SET designation = 'Adufe tradicional', last_update_date = @d, last_update_time = @t
WHERE reference = 'A001';

-- 3) Linha CASE001 da fatura ADM06013159066 passa de 1 para 2 unidades  -> UPDATE na FactVendas
UPDATE invoices_lines SET quantity = 2, line_total = 112, line_vat = 25.76,
       last_update_date = @d, last_update_time = @t
WHERE invoice_stamp_id = 'ADM06013159066,541488606' AND product = 'CASE001';

--    Cabeçalho corrigido em conformidade (frete = 2,5% dos produtos), para não gerar correções P2/P3
UPDATE invoices SET products_total = 2114, shipping_cost = 52.85, total_for_vat = 2166.85,
       vat_value = 486.22, final_total = 2653.07, last_update_date = @d, last_update_time = @t
WHERE invoice_stamp_id = 'ADM06013159066,541488606';
GO

/* ---------------------------------------------------------------------
   >>> Agora executar o 00_Master no Visual Studio <<<
   --------------------------------------------------------------------- */

/* ---------------------------------------------------------------------
   BLOCO 4 - Estado DEPOIS (tirar print do resultado)
   --------------------------------------------------------------------- */
-- Esperado: 2 versões do cliente 3 (Centro com DataFim e Atual = 0; Norte com Atual = 1)
SELECT ClienteKey, ClienteID, Nome, Zona, DataInicio, DataFim, Atual
FROM MoreRhythm_DM.dbo.DimCliente WHERE ClienteID = 3 ORDER BY ClienteKey;

-- Esperado: continua 1 versão, com a designação nova
SELECT ProdutoKey, ProdutoID, Designacao, DataInicio, DataFim, Atual
FROM MoreRhythm_DM.dbo.DimProduto WHERE ProdutoID = 'A001';

-- Esperado: CASE001 com Quantidade 2 e ValorProdutos 112; o frete das 3 linhas é repartido de novo
SELECT f.NumeroFatura, p.ProdutoID, f.Quantidade, f.ValorProdutos, f.ValorIVA, f.ValorFrete
FROM MoreRhythm_DM.dbo.FactVendas f
JOIN MoreRhythm_DM.dbo.DimProduto p ON p.ProdutoKey = f.ProdutoKey
WHERE f.NumeroFatura = 'ADM06013159066,541488606'
ORDER BY p.ProdutoID;

-- Esperado: continua com 93 linhas (a linha foi atualizada, não inserida)
SELECT COUNT(*) AS LinhasFactVendas FROM MoreRhythm_DM.dbo.FactVendas;

-- Esperado: customers, products, invoices e invoices_lines com data de corte nova
SELECT * FROM MoreRhythm_SA.dbo.ETL_Control ORDER BY TableName;
GO

/* ---------------------------------------------------------------------
   BLOCO 5 (opcional) - Repor a BD fonte como estava
   --------------------------------------------------------------------- */
-- USE master;
-- ALTER DATABASE MoreRhythm SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
-- RESTORE DATABASE MoreRhythm FROM DISK = 'MoreRhythm_antes_teste_incremental.bak' WITH REPLACE;
-- ALTER DATABASE MoreRhythm SET MULTI_USER;
