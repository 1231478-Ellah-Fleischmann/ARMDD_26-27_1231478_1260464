-- A13: Vendas sem IVA em 2025 por segmento do cliente, com drill down até ao cliente
USE MoreRhythm_DM;
SELECT c.Segmento, c.Nome AS Cliente, SUM(f.ValorSemIVAEUR) AS VendasSemIVA
FROM FactVendas f
JOIN DimData    d ON d.DataKey    = f.DataFaturaKey
JOIN DimCliente c ON c.ClienteKey = f.ClienteKey
WHERE d.Ano = 2025
GROUP BY ROLLUP (c.Segmento, c.Nome)
ORDER BY c.Segmento, c.Nome;