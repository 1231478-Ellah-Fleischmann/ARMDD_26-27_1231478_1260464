# ARMDD 2026/2027 — Data Mart de Vendas More Rhythm, SA

Trabalho prático de Armazéns de Dados (Mestrado em Engenharia Informática, ISEP).

**Grupo:** 1231478 - Ellah Fleischmann | 1260464 - Raphael Moragas
**Docente PL:** Paulo Oliveira (pjo@isep.ipp.pt)

## Objetivo
Data mart para análise histórica das vendas (faturação) a clientes, ao nível da linha de fatura, com processo ETL incremental em SSIS e análises em Power BI.

## Estrutura do repositório
| Pasta | Conteúdo |
|---|---|
| `docs/` | Relatórios, modelo dimensional, mapeamentos, SCD, data profiling, registo de decisões |
| `SQL Scripts/Staging` | Criação da staging area: um script `Create<Tabela>.sql` por tabela |
| `SQL Scripts/DataMart` | Criação do Data Mart: dimensões, DimData e tabela de factos |
| `SQL Scripts/Profiling` | Queries de análise de qualidade dos dados |
| `SQL Scripts/Analises` | Queries das 20 análises multidimensionais |
| `MoreRhythm ETL/` | Integration Services Project |
| `Files/` | Ficheiros externos lidos pelo ETL (CSV das taxas de câmbio do BCE) |
| `config/` | Ficheiro de parametrizações (servidores e bases de dados) |
| `powerbi/` | Relatório Power BI (formato .pbip) |

## Como executar
1. Anexar a BD operacional `MoreRhythm` (ver `BD/Instruções.txt`; os ficheiros .mdf/.ldf não estão no repositório).
2. Executar os scripts SQL (um ficheiro `Create<Tabela>.sql` por tabela):
   1. `SQL Scripts/Staging/CreateDatabase.sql` e depois todos os outros ficheiros de `SQL Scripts/Staging` (por qualquer ordem)
   2. `SQL Scripts/DataMart/CreateDatabase.sql`, depois as dimensões (`CreateDimData`, `CreateDimCliente`, `CreateDimProduto`, `CreateDimFornecedor`, `CreateDimEmpregado`, `CreateDimMoeda`) e por último `CreateFactVendas.sql`
3. Ajustar os parâmetros do projeto SSIS (`Project.params`): servidores, nomes das BDs e `PackagePath` (pasta raiz do repositório, onde estão as pastas `Files` e `SQL Scripts`).
4. Executar `MoreRhythm ETL/00_Master.dtsx`.

## Entregas
- **1ª parte** (relatório PDF): 15/11/2026, 23h59
- **2ª parte** (relatório final + projeto SSIS, ZIP): 13/12/2026, 23h59

## Convenções
- Branches: `feat/<tarefa>`, `docs/<tarefa>`, `fix/<tarefa>`; integração na `main` por pull request.
- Packages e scripts com prefixo numérico indicando a ordem de execução.