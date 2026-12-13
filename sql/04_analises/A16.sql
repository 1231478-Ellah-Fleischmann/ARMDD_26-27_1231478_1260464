-- A16: Nº de faturas e valor médio por fatura em 2025, por tipo de cliente (drill down até ao cliente)
USE MoreRhythm_DM;
SELECT c.TipoCliente, c.Nome AS Cliente,
       COUNT(DISTINCT f.NumeroFatura) AS NumFaturas,
       SUM(f.ValorComIVAEUR) AS VendasComIVA,
       SUM(f.ValorComIVAEUR) / COUNT(DISTINCT f.NumeroFatura) AS ValorMedioFatura
FROM FactVendas f
JOIN DimData    d ON d.DataKey    = f.DataFaturaKey
JOIN DimCliente c ON c.ClienteKey = f.ClienteKey
WHERE d.Ano = 2025
GROUP BY ROLLUP (c.TipoCliente, c.Nome)
ORDER BY c.TipoCliente, c.Nome;