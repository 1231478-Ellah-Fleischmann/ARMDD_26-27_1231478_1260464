/* =====================================================================
   ARMDD - More Rhythm | Validação das análises 6 e 10 (enunciado v2)
   ===================================================================== */
USE MoreRhythm;
GO
SET DATEFIRST 7;  -- padrão do SQL Server (semana começa ao domingo)

/* V14 - Em que semana cai cada data de fatura?
   Hipótese: 31/03/2025 é a 14.ª semana nas duas regras (ISO e SQL Server). */
SELECT invoice_date,
       DATENAME(WEEKDAY, invoice_date)   dia_semana,
       DATEPART(ISO_WEEK, invoice_date)  semana_iso,
       DATEPART(WEEK, invoice_date)      semana_sql_server,
       COUNT(*)                          n_faturas
FROM invoices
GROUP BY invoice_date
ORDER BY invoice_date;

/* V15 - Análise 6: faturas a clientes da zona Norte na 14.ª semana de 2025 */
SELECT 'ISO' regra, COUNT(DISTINCT i.invoice_stamp_id) n_faturas
FROM invoices i
JOIN customers c ON c.number = i.customer
JOIN zones z     ON z.code = c.zone
WHERE z.zone = 'Norte' AND YEAR(i.invoice_date) = 2025 AND DATEPART(ISO_WEEK, i.invoice_date) = 14
UNION ALL
SELECT 'SQL Server', COUNT(DISTINCT i.invoice_stamp_id)
FROM invoices i
JOIN customers c ON c.number = i.customer
JOIN zones z     ON z.code = c.zone
WHERE z.zone = 'Norte' AND YEAR(i.invoice_date) = 2025 AND DATEPART(WEEK, i.invoice_date) = 14;

/* V16 - Análise 10: como se chamam as famílias na fonte?
   Hipótese: "Artigos de Pilhas" é o nome (name) e "Pilhas" a referência (reference). */
SELECT reference, name, classification
FROM families
WHERE name LIKE '%Pilha%' OR reference LIKE '%Pilha%'
   OR name LIKE '%Acess%' OR reference LIKE '%Acess%';

/* V17 - Análise 10: linhas vendidas no 2.º trimestre de 2025 dessas famílias,
   por data, para ver o efeito do feriado de 01/05 (quinta-feira). */
SELECT i.invoice_date,
       DATENAME(WEEKDAY, i.invoice_date) dia_semana,
       f.reference familia,
       COUNT(*) n_linhas,
       SUM(il.line_total + il.line_vat) valor_com_iva_sem_frete
FROM invoices i
JOIN invoices_lines il ON il.invoice_stamp_id = i.invoice_stamp_id
JOIN products p        ON p.reference = il.product
JOIN families f        ON f.reference = p.family
WHERE i.invoice_date BETWEEN '2025-04-01' AND '2025-06-30'
  AND (f.name LIKE '%Pilha%' OR f.reference LIKE '%Pilha%'
       OR f.name LIKE '%Acess%' OR f.reference LIKE '%Acess%')
GROUP BY i.invoice_date, DATENAME(WEEKDAY, i.invoice_date), f.reference
ORDER BY i.invoice_date;