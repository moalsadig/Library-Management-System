# Library Management System

CMPE343 Database Management Systems and Programming I — Individual term project.

## Technology
- PostgreSQL
- Supabase (cloud-hosted PostgreSQL)
- GitHub for version control and project publication

## Files
- `database/schema.sql`: creates nine relational tables, keys, checks, and indexes.
- `database/insert_data.sql`: inserts sample data and demonstrates update/delete DML.
- `queries/15_queries.sql`: fifteen retrieval and management queries.
- `docs/ER_Diagram.mmd`: Mermaid ER diagram source.

## Run order
1. Run `database/schema.sql` in a new PostgreSQL database.
2. Run `database/insert_data.sql`.
3. Run each statement in `queries/15_queries.sql` and capture readable result screenshots.

## Important implementation note
The sample DML demonstrates insert, update, and delete. For a real circulation workflow, loan creation and return should also update `books.available_copies` in a transaction or through database triggers. The current project schema includes the stock fields and constraints; do not claim automated stock adjustment unless you implement and test it.

## Before submission
- Replace sample data if your instructor expects locally relevant examples.
- Add your name and actual contribution to the report.
- Add screenshots captured from your own database execution.
- Create a GitHub repository and publish this folder.
- Create a Supabase project and verify the SQL runs successfully.
