-- A15: Vendas sem IVA e nº de faturas em 2025, por grupo do empregado, com drill down até ao empregado
USE MoreRhythm_DM;
SELECT e.Grupo, e.Nome AS Empregado,
       SUM(f.ValorSemIVAEUR) AS VendasSemIVA, COUNT(DISTINCT f.NumeroFatura) AS NumFaturas
FROM FactVendas f
JOIN DimData      d ON d.DataKey      = f.DataFaturaKey
JOIN DimEmpregado e ON e.EmpregadoKey = f.EmpregadoKey
WHERE d.Ano = 2025
GROUP BY ROLLUP (e.Grupo, e.Nome)
ORDER BY e.Grupo, e.Nome;