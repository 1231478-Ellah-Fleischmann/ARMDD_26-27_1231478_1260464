-- A8: IVA faturado na primavera de 2025, por cidade do cliente e família de produto
USE MoreRhythm_DM;
SELECT c.Cidade, p.Familia, SUM(f.ValorIVAEUR) AS IVA
FROM FactVendas f
JOIN DimData    d ON d.DataKey    = f.DataFaturaKey
JOIN DimCliente c ON c.ClienteKey = f.ClienteKey
JOIN DimProduto p ON p.ProdutoKey = f.ProdutoKey
WHERE d.AnoEstacao = 2025 AND d.Estacao = 'Primavera'
GROUP BY c.Cidade, p.Familia
ORDER BY c.Cidade, p.Familia;