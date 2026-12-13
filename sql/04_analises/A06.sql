-- A6: Vendas com IVA à zona Norte na 14.ª semana (ISO) de 2025, por família, com drill down até ao produto
USE MoreRhythm_DM;
SELECT p.Familia, p.Designacao AS Produto, SUM(f.ValorComIVAEUR) AS VendasComIVA
FROM FactVendas f
JOIN DimData    d ON d.DataKey    = f.DataFaturaKey
JOIN DimCliente c ON c.ClienteKey = f.ClienteKey
JOIN DimProduto p ON p.ProdutoKey = f.ProdutoKey
WHERE c.Zona = 'Norte' AND d.AnoSemanaISO = 2025 AND d.SemanaISO = 14
GROUP BY ROLLUP (p.Familia, p.Designacao)
ORDER BY p.Familia, p.Designacao;