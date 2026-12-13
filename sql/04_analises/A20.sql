-- A20: Margem bruta estimada em 2025 (valor dos produtos - quantidade x custo de tabela), por classificação e família
USE MoreRhythm_DM;
SELECT p.ClassificacaoFamilia, p.Familia,
       SUM(f.ValorProdutosEUR)                  AS ValorProdutos,
       SUM(f.Quantidade * p.CustoTabela)        AS CustoEstimado,
       SUM(f.ValorProdutosEUR) - SUM(f.Quantidade * p.CustoTabela) AS MargemBruta,
       (SUM(f.ValorProdutosEUR) - SUM(f.Quantidade * p.CustoTabela)) / NULLIF(SUM(f.ValorProdutosEUR), 0) AS PercMargem
FROM FactVendas f
JOIN DimData    d ON d.DataKey    = f.DataFaturaKey
JOIN DimProduto p ON p.ProdutoKey = f.ProdutoKey
WHERE d.Ano = 2025
GROUP BY ROLLUP (p.ClassificacaoFamilia, p.Familia)
ORDER BY p.ClassificacaoFamilia, p.Familia;