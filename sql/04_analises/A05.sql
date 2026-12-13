-- A5: Vendas com IVA no último dia de cada mês de 2025, por categoria, com drill down até ao produto
USE MoreRhythm_DM;
SELECT p.Categoria, p.Designacao AS Produto, SUM(f.ValorComIVAEUR) AS VendasComIVA
FROM FactVendas f
JOIN DimData    d ON d.DataKey    = f.DataFaturaKey
JOIN DimProduto p ON p.ProdutoKey = f.ProdutoKey
WHERE d.Ano = 2025 AND d.UltimoDiaMes = 1
GROUP BY ROLLUP (p.Categoria, p.Designacao)
ORDER BY p.Categoria, p.Designacao;