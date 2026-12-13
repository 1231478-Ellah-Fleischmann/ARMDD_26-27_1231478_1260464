-- A18: Vendas com IVA por estação do ano (2025), por país e zona do fornecedor, com drill down até ao fornecedor
USE MoreRhythm_DM;
SELECT d.Estacao, fo.Pais, fo.Zona, fo.Nome AS Fornecedor, SUM(f.ValorComIVAEUR) AS VendasComIVA
FROM FactVendas f
JOIN DimData       d  ON d.DataKey        = f.DataFaturaKey
JOIN DimFornecedor fo ON fo.FornecedorKey = f.FornecedorKey
WHERE d.AnoEstacao = 2025
GROUP BY d.Estacao, ROLLUP (fo.Pais, fo.Zona, fo.Nome)
ORDER BY d.Estacao, fo.Pais, fo.Zona, fo.Nome;