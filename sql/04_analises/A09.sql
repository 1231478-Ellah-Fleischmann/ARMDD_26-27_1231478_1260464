-- A9: Vendas sem IVA e sem frete, categorias Ar, Cordas e Membranas, 2025
--     por cliente (roll up à zona) e por mês (roll up ao trimestre)
USE MoreRhythm_DM;

-- Nível agregado: zona x trimestre
SELECT c.Zona, d.Trimestre, SUM(f.ValorProdutosEUR) AS VendasSemIVASemFrete
FROM FactVendas f
JOIN DimData    d ON d.DataKey    = f.DataFaturaKey
JOIN DimCliente c ON c.ClienteKey = f.ClienteKey
JOIN DimProduto p ON p.ProdutoKey = f.ProdutoKey
WHERE d.Ano = 2025 AND p.Categoria IN ('Ar', 'Cordas', 'Membranas')
GROUP BY ROLLUP (c.Zona), ROLLUP (d.Trimestre)
ORDER BY c.Zona, d.Trimestre;

-- Nível detalhado: cliente x mês
SELECT c.Zona, c.Nome AS Cliente, d.Mes, d.NomeMes, SUM(f.ValorProdutosEUR) AS VendasSemIVASemFrete
FROM FactVendas f
JOIN DimData    d ON d.DataKey    = f.DataFaturaKey
JOIN DimCliente c ON c.ClienteKey = f.ClienteKey
JOIN DimProduto p ON p.ProdutoKey = f.ProdutoKey
WHERE d.Ano = 2025 AND p.Categoria IN ('Ar', 'Cordas', 'Membranas')
GROUP BY c.Zona, c.Nome, d.Mes, d.NomeMes
ORDER BY c.Zona, c.Nome, d.Mes;