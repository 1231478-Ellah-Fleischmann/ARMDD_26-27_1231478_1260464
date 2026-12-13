-- A11: Vendas com IVA em 2025, por ano, trimestre e mês (drill down)
USE MoreRhythm_DM;
SELECT d.Ano, d.Trimestre, d.Mes, d.NomeMes, SUM(f.ValorComIVAEUR) AS VendasComIVA
FROM FactVendas f
JOIN DimData d ON d.DataKey = f.DataFaturaKey
WHERE d.Ano = 2025
GROUP BY ROLLUP (d.Ano, d.Trimestre, (d.Mes, d.NomeMes))
ORDER BY d.Ano, d.Trimestre, d.Mes;