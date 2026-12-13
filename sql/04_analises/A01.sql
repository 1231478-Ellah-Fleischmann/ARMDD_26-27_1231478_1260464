-- A1: Vendas com IVA no 1.º semestre de 2025, por zona do cliente e categoria de produto
USE MoreRhythm_DM;
SELECT c.Zona, p.Categoria, SUM(f.ValorComIVAEUR) AS VendasComIVA
FROM FactVendas f
JOIN DimData    d ON d.DataKey    = f.DataFaturaKey
JOIN DimCliente c ON c.ClienteKey = f.ClienteKey
JOIN DimProduto p ON p.ProdutoKey = f.ProdutoKey
WHERE d.Ano = 2025 AND d.Semestre = 1
GROUP BY c.Zona, p.Categoria
ORDER BY c.Zona, p.Categoria;