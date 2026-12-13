# ARMDD 2026/2027 - Data Mart de Vendas More Rhythm, SA

Trabalho prático de Armazéns de Dados (Mestrado em Engenharia Informática, ISEP).

**Grupo:** 1231478 - Ellah Fleischmann | 1260464 - Raphael Moragas
**Docente PL:** Paulo Oliveira (pjo@isep.ipp.pt)

## Objetivo
Data Mart para a análise histórica das vendas (faturação) a clientes, ao nível da linha de fatura, com processo ETL incremental em SSIS e 20 análises multidimensionais em Power BI.

## Estrutura do repositório
| Pasta | Conteúdo |
|---|---|
| `BD/` | Ficheiros externos lidos pelo ETL (`ECB Data EUR GBP.csv` e `DimData.csv`) e instruções para anexar a base de dados operacional |
| `sql/01_staging/` | Criação da staging area (MoreRhythm_SA): um script `Create<Tabela>.sql` por tabela |
| `sql/02_datamart/` | Criação do Data Mart (MoreRhythm_DM): dimensões e tabela de factos |
| `sql/03_profiling/` | Consultas de data profiling |
| `sql/04_analises/` | Consultas SQL das 20 análises (`A01.sql` a `A20.sql`), usadas para validar o Power BI |
| `sql/05_testes/` | Script do teste de carregamento incremental |
| `ssis/MoreRhythm_ETL/` | Integration Services Project com os packages 00_Master a 05_Carregar_Factos |
| `ssis/auxiliares/` | Projetos auxiliares usados uma única vez para gerar o ficheiro `DimData.csv` (não fazem parte do ETL) |
| `powerbi/` | Relatório Power BI com as 20 análises (`MoreRhythm_Analises.pbix`) |
| `docs/parte1/` | Relatório da 1.ª parte (PDF e Markdown) e registo de decisões de desenho |
| `docs/parte2/relatorio` | Relatório final (1.ª e 2.ª partes) e respetivas figuras |
| `docs/data-profiling/`, `docs/modelo-dimensional/` | Resultados do data profiling e diagrama da base de dados de origem |

## Como executar
1. Anexar a base de dados operacional `MoreRhythm` (ver `BD/Instruções.txt`; os ficheiros .mdf/.ldf não estão no repositório).
2. Executar os scripts SQL:
   1. `sql/01_staging/CreateDatabase.sql` e depois os restantes ficheiros de `sql/01_staging` (por qualquer ordem);
   2. `sql/02_datamart/CreateDatabase.sql`, depois as dimensões (`CreateDimData`, `CreateDimCliente`, `CreateDimProduto`, `CreateDimFornecedor`, `CreateDimEmpregado`, `CreateDimMoeda`) e por último `CreateFactVendas.sql`.
3. Ajustar os parâmetros do projeto SSIS (`Project.params`): `SourceServerName`, `SourceDBName`, `ServerName`, `StagingAreaDBName`, `DataMartDBName` e `PackagePath` (pasta raiz do repositório, onde estão as pastas `BD` e `sql`).
4. Executar `ssis/MoreRhythm_ETL/MoreRhythm_ETL/00_Master.dtsx`. A primeira execução carrega tudo; as seguintes são incrementais.
5. Abrir `powerbi/MoreRhythm_Analises.pbix` e atualizar os dados (ligação ao servidor e à base de dados MoreRhythm_DM).

## Entregas
- **1.ª parte** (relatório PDF): 15/11/2026, 23h59
- **2.ª parte** (relatório final + projeto SSIS, ZIP): 13/12/2026, 23h59

## Convenções
- Branches por tarefa (`feature/<tarefa>`, `fix/<tarefa>`), integradas na `main` por pull request.
- Packages e scripts com prefixo numérico a indicar a ordem de execução.
- O `Project.params` local (com o `PackagePath` de cada máquina) não é enviado para o repositório.