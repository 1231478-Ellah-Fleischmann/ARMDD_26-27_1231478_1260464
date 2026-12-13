-- A7: Quantidades no 1.º quadrimestre de 2025, por cliente e produto, com roll up ao tipo de cliente
USE MoreRhythm_DM;
SELECT c.TipoCliente, c.Nome AS Cliente, SUM(f.Quantidade) AS Quantidade
FROM FactVendas f
JOIN DimData    d ON d.DataKey    = f.DataFaturaKey
JOIN DimCliente c ON c.ClienteKey = f.ClienteKey
WHERE d.Ano = 2025 AND d.Quadrimestre = 1
GROUP BY ROLLUP (c.TipoCliente, c.Nome)
ORDER BY c.TipoCliente, c.Nome;