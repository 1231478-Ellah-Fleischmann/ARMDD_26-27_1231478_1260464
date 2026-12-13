-- A17: Vendas com IVA em 2025 por país, cidade e localidade do cliente (drill down até ao cliente)
USE MoreRhythm_DM;
SELECT c.Pais, c.Cidade, c.Localidade, SUM(f.ValorComIVAEUR) AS VendasComIVA
FROM FactVendas f
JOIN DimData    d ON d.DataKey    = f.DataFaturaKey
JOIN DimCliente c ON c.ClienteKey = f.ClienteKey
WHERE d.Ano = 2025
GROUP BY ROLLUP (c.Pais, c.Cidade, c.Localidade)
ORDER BY c.Pais, c.Cidade, c.Localidade;