# Music Store Data Analysis - SQL Project

## Project Overview
This project involves a comprehensive analysis of an online music store's database using **PostgreSQL**. The goal is to extract actionable insights from the store's data, including information about employees, customers, invoices, tracks, albums, and artists.

The analysis is structured into three levels of difficulty:
1.  **Easy**: Basic data exploration and aggregation.
2.  **Moderate**: Complex joins and subqueries to identify trends.
3.  **Advanced**: Advanced SQL techniques like Common Table Expressions (CTEs) and Window Functions for deep insights.

## Database Schema
The project utilizes a relational database with the following structure:
- **Employee**: Staff details and hierarchy.
- **Customer**: Client information.
- **Invoice & Invoice Line**: Sales transactions and line-level details.
- **Track, Album, & Artist**: Music metadata.
- **Genre & Media Type**: Categorization of music.

![Database Schema](docs/MusicDatabaseSchema.png)

## Project Structure
```text
Music-Store-Analysis/
├── data/                  # Raw data files (CSVs, Zips)
├── docs/                  # Documentation and diagrams
├── schema/                # Database schema/dump
├── sql_queries/           # Main analysis queries
├── tests/                 # Data validation and test scripts
├── .gitignore             # Git ignore configuration
└── README.md              # Project documentation
```

## Key Analysis Questions
The analysis answers several business questions, such as:
- Who are the senior-most employees?
- Which countries and cities generate the most revenue?
- Who are the top-spending customers?
- Which artists are the most popular based on genre and sales?
- What is the most popular music genre in each country?

## How to Run
1.  **Setup Database**: Use the script in `schema/Music_Store_database.sql` to create the database and tables in PostgreSQL.
2.  **Load Data**: Import the CSV files from the `data/` folder into their respective tables.
3.  **Run Queries**: Execute the queries found in `sql_queries/Music_Store_Query.sql` using pgAdmin4 or any SQL client.
4.  **Validate**: Run the scripts in `tests/data_integrity_tests.sql` to ensure data consistency.

## Tools Used
*   **Database**: PostgreSQL
*   **Interface**: pgAdmin4
*   **Documentation**: Markdown

---
*Created by [Your Name]*
