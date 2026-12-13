-- A10: Vendas com IVA e quantidades em dias úteis do 2.º trimestre de 2025,
--      famílias Acessórios e Artigos de Pilhas, por zona do fornecedor e zona do cliente
USE MoreRhythm_DM;
SELECT fo.Zona AS ZonaFornecedor, fo.Nome AS Fornecedor,
       c.Zona AS ZonaCliente, c.Nome AS Cliente, p.Familia,
       SUM(f.ValorComIVAEUR) AS VendasComIVA, SUM(f.Quantidade) AS Quantidade
FROM FactVendas f
JOIN DimData       d  ON d.DataKey        = f.DataFaturaKey
JOIN DimFornecedor fo ON fo.FornecedorKey = f.FornecedorKey
JOIN DimCliente    c  ON c.ClienteKey     = f.ClienteKey
JOIN DimProduto    p  ON p.ProdutoKey     = f.ProdutoKey
WHERE d.Ano = 2025 AND d.Trimestre = 2 AND d.FimDeSemana = 0
  AND p.Familia IN ('Acessórios', 'Artigos de Pilhas')
GROUP BY fo.Zona, fo.Nome, c.Zona, c.Nome, p.Familia
ORDER BY fo.Zona, fo.Nome, c.Zona, c.Nome;