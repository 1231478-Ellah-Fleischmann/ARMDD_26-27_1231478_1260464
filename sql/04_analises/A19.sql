-- A19: Valores com IVA por mês segundo a data de pagamento (role-playing da DimData)
USE MoreRhythm_DM;
SELECT d.Ano, d.Mes, d.NomeMes, SUM(f.ValorComIVAEUR) AS RecebidoComIVA
FROM FactVendas f
JOIN DimData d ON d.DataKey = f.DataPagamentoKey
GROUP BY ROLLUP (d.Ano, (d.Mes, d.NomeMes))
ORDER BY d.Ano, d.Mes;