-- A14: Vendas com IVA e quantidades em 2025, por classificação, família e produto
USE MoreRhythm_DM;
SELECT p.ClassificacaoFamilia, p.Familia, p.Designacao AS Produto,
       SUM(f.ValorComIVAEUR) AS VendasComIVA, SUM(f.Quantidade) AS Quantidade
FROM FactVendas f
JOIN DimData    d ON d.DataKey    = f.DataFaturaKey
JOIN DimProduto p ON p.ProdutoKey = f.ProdutoKey
WHERE d.Ano = 2025
GROUP BY ROLLUP (p.ClassificacaoFamilia, p.Familia, p.Designacao)
ORDER BY p.ClassificacaoFamilia, p.Familia, p.Designacao;