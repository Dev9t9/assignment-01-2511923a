# Assignment 02 - Data Engineering & Analytics
**Student ID:** 2511923

## Assignment Overview
This repository contains my submission for Assignment 02. I've implemented solutions for all six parts, covering everything from relational database design and NoSQL operations to building a data warehouse and a vector-based search demo.

## Instructions Followed
- **Repo Name:** `assignment-01-2511923`
- **Structure:** Followed the exact folder hierarchy requested.
- **SQL:** All queries are executable and include the required headers (e.g., `-- Q1:`).
- **Notebooks:** Saved with all outputs and visualizations (specifically for Part 4).
- **Headers:** Used `##` section headers exactly as described in the requirements.

## Repository Structure
```text
assignment-01-2511923/
│
├── README.md
│
├── datasets/
│   ├── orders_flat.csv
│   ├── retail_transactions.csv
│   ├── customers.csv
│   ├── orders.json
│   └── products.parquet
│
├── part1-rdbms/
│   ├── schema_design.sql
│   ├── normalization.md
│   └── queries.sql
│
├── part2-nosql/
│   ├── sample_documents.json
│   ├── mongo_queries.js
│   └── rdbms_vs_nosql.md
│
├── part3-datawarehouse/
│   ├── star_schema.sql
│   ├── etl_notes.md
│   └── dw_queries.sql
│
├── part4-vector-db/
│   ├── embeddings_demo.ipynb
│   └── vector_db_reflection.md
│
├── part5-datalake/
│   ├── duckdb_queries.sql
│   └── architecture_choice.md
│
└── part6-capstone/
    ├── architecture_diagram.png
    └── design_justification.md
```

## Summary of Work
I finished all six parts of the assignment. Here is a brief look at what's included:

*   **Part 1 (RDBMS)**: I focused on 3NF normalization to handle data anomalies and wrote SQL for analytical tasks like top products and customer orders.
*   **Part 2 (NoSQL)**: Created nested MongoDB documents for different products and explained the trade-offs between RDBMS and NoSQL in healthcare.
*   **Part 3 (Data Warehouse)**: Set up a Star Schema and documented the ETL decisions I made while cleaning the retail dataset.
*   **Part 4 (Vector DB)**: Built a notebook to demonstrate semantic search using embeddings for cricket and legal queries.
*   **Part 5 (Data Lake)**: Used DuckDB to run joins across CSV, JSON, and Parquet files simultaneously.
*   **Part 6 (Capstone)**: Designed a large-scale hospital system architecture, including a diagram and a justification of the storage layers used.
