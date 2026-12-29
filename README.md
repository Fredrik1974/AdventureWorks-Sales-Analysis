# AdventureWorks Sales Analysis

## Projektbeskrivning

Individuell inlämningsuppgift inom SQL och databaser
på Data Scientist-utbildningen vid EC Utbildning.

Projektets syfte är att analysera registrerad försäljning
i AdventureWorks2025 med hjälp av SQL och Python.

## Frågeställningar

- Vilka produktkategorier genererar högst respektive
  lägst försäljningsvärde?
- Hur utvecklas försäljningen över tid?
- Hur fördelas försäljningen mellan regioner och har
  regionen med högst försäljning även flest unika kunder?

## Tekniker och verktyg

- Microsoft SQL Server 2025 och T-SQL
- Python, pandas, SQLAlchemy och pyodbc
- Matplotlib
- Jupyter Notebook och Visual Studio Code
- Docker Desktop och DrawDB

## Projektstruktur

| Mapp | Innehåll |
|---|---|
| notebooks | Analysrapport med kod, resultat och slutsatser |
| sql_queries | SQL-frågor för kartläggning, analys och validering |
| images | Exporterad datamodell |
| models | Redigerbar datamodell i JSON-format |

## Förutsättningar och körning

Projektet förutsätter tillgång till Microsoft SQL Server 2025,
databasen AdventureWorks2025 samt ODBC Driver 18 for SQL Server.

Projektets Python-beroenden finns dokumenterade i
`requirements.txt`.

Analysen genomförs i Jupyter Notebook med anslutning
till SQL Server.

## Analysrapport

[AdventureWorks_Analysis.ipynb](notebooks/AdventureWorks_Analysis.ipynb)

Rapporten innehåller databaskartläggning, datamodell,
försäljningsanalyser, visualiseringar, valideringar
och affärsmässiga slutsatser.