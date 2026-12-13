-- A2: Frete em fevereiro de 2025, por cidade do cliente e família de produto
USE MoreRhythm_DM;
SELECT c.Cidade, p.Familia, SUM(f.ValorFreteEUR) AS Frete
FROM FactVendas f
JOIN DimData    d ON d.DataKey    = f.DataFaturaKey
JOIN DimCliente c ON c.ClienteKey = f.ClienteKey
JOIN DimProduto p ON p.ProdutoKey = f.ProdutoKey
WHERE d.Ano = 2025 AND d.Mes = 2
GROUP BY c.Cidade, p.Familia
ORDER BY c.Cidade, p.Familia;