-- A3: Quantidades vendidas no 1.º trimestre de 2025, por fornecedor e empregado
USE MoreRhythm_DM;
SELECT fo.Nome AS Fornecedor, e.Nome AS Empregado, SUM(f.Quantidade) AS Quantidade
FROM FactVendas f
JOIN DimData       d  ON d.DataKey        = f.DataFaturaKey
JOIN DimFornecedor fo ON fo.FornecedorKey = f.FornecedorKey
JOIN DimEmpregado  e  ON e.EmpregadoKey   = f.EmpregadoKey
WHERE d.Ano = 2025 AND d.Trimestre = 1
GROUP BY fo.Nome, e.Nome
ORDER BY fo.Nome, e.Nome;