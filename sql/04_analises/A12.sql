-- A12: Top 5 produtos por quantidade vendida em 2025
USE MoreRhythm_DM;
SELECT TOP 5 WITH TIES p.Designacao, SUM(f.Quantidade) AS Quantidade
FROM FactVendas f
JOIN DimData    d ON d.DataKey    = f.DataFaturaKey
JOIN DimProduto p ON p.ProdutoKey = f.ProdutoKey
WHERE d.Ano = 2025
GROUP BY p.Designacao
ORDER BY Quantidade DESC;