-- A4: Vendas sem IVA e IVA em 2025, por cliente e funcionário
USE MoreRhythm_DM;
SELECT c.Nome AS Cliente, e.Nome AS Empregado,
       SUM(f.ValorSemIVAEUR) AS VendasSemIVA, SUM(f.ValorIVAEUR) AS IVA
FROM FactVendas f
JOIN DimData      d ON d.DataKey      = f.DataFaturaKey
JOIN DimCliente   c ON c.ClienteKey   = f.ClienteKey
JOIN DimEmpregado e ON e.EmpregadoKey = f.EmpregadoKey
WHERE d.Ano = 2025
GROUP BY c.Nome, e.Nome
ORDER BY c.Nome, e.Nome;