# University Student Admission and Course Registration System — PostgreSQL Backend

This repository contains the PostgreSQL database component for the OOP1 University Student Admission and Course Registration Management System.

## Contents

- `sql/00_create_database.sql` — create the database.
- `sql/01_create_tables.sql` — original ten-table schema supplied with the project.
- `sql/02_queries_used_by_application.sql` — reference SQL queries for the application workflows.
- `sql/03_optional_views.sql` — optional reporting views (additional).
- `sql/04_optional_indexes.sql` — optional performance indexes (additional).
- `sql/05_optional_functions_triggers.sql` — optional registration eligibility trigger (additional).
- `sql/06_optional_procedures.sql` — optional admission decision procedure (additional).
- `docs/DATABASE_PHYSICAL_MODEL.md` — physical model and relationships.
- `docs/APPLICATION_INTEGRATION.md` — Python/psycopg2 integration notes.
- `docs/SOURCE_AUDIT.md` — what was found in the supplied project and what is additional.
- `tests/verify_database.sql` — read-only database structure verification.

## Setup using pgAdmin

1. Open pgAdmin and connect to your PostgreSQL server.
2. Open Query Tool while connected to the default `postgres` database.
3. Run `sql/00_create_database.sql` once.
4. Refresh the Databases list and connect to `university_registration_db`.
5. Open Query Tool for `university_registration_db`.
6. Run `sql/01_create_tables.sql`.
7. Run `tests/verify_database.sql`. The expected table count is 10.
8. Optional: run the `03`–`06` SQL scripts only if required and after reviewing them.

## Setup using psql

```bash
psql -U postgres -d postgres -f sql/00_create_database.sql
psql -U postgres -d university_registration_db -f sql/01_create_tables.sql
psql -U postgres -d university_registration_db -f tests/verify_database.sql
```

## Python connection

The supplied application uses `psycopg2`. Install it with:

```bash
python -m pip install psycopg2-binary
```

Configure the local database connection without committing credentials. See `docs/APPLICATION_INTEGRATION.md`.

## Security

Never upload a real password, private student data, or production credentials to GitHub. `config.py` is intentionally excluded.

## Status and limitations

The core ten-table schema is taken from the uploaded `.sys` source. The optional views, indexes, trigger/function and procedure are new proposed additions; they were not present in the uploaded SQL files and are not claimed to be integrated into the Python GUI. The SQL scripts have not been run on the user's local PostgreSQL server. Verify them in pgAdmin before submission.

## GitHub upload

Create an empty GitHub repository, then from this extracted folder run:

```bash
git init
git add .
git commit -m "Add OOP1 PostgreSQL backend"
git branch -M main
git remote add origin YOUR_GITHUB_REPOSITORY_URL
git push -u origin main
```
