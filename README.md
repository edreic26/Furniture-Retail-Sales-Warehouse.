# LSG Furniture Warehouse

This is a small dbt project for a furniture retail sales warehouse. It uses DuckDB as the local database, CSV files in `seeds/` as raw input data, and dbt models to clean and summarize sales and product information.

## Should This Repo Have One README Or Two?

For this repo, one main `README.md` is the best practice.

Use the root README for:

- What the project does
- How to install requirements
- How to run the project locally
- Common commands
- Folder structure

A second README is only useful when a subfolder needs its own detailed instructions, such as `docs/README.md`, `models/README.md`, or `warehouse/README.md`. Right now, this project is small enough that one README keeps things easier for beginners.

## Project Structure

```text
lsg_furniture_warehouse/
├── dbt_project.yml          # Main dbt project settings
├── profiles.yml             # Local DuckDB connection settings
├── models/
│   ├── raw/                 # Source definitions
│   ├── clean/               # Cleaned sales and product models
│   ├── marts/               # Final reporting models
│   └── sql_model_query_tester/
├── seeds/                   # CSV source data
├── warehouse/               # Local DuckDB database file
├── tests/                   # Custom dbt tests, if added later
├── macros/                  # Custom dbt macros, if added later
└── README.md
```

## What Gets Built

Raw CSV files:

- `seeds/raw_retailer_sales.csv`
- `seeds/raw_products.csv`

Clean models:

- `clean_retailer_sales`
- `clean_product_catalog`

Mart models:

- `mart_daily_retailer_sales`
- `mart_product_performance`

The local database is configured in `profiles.yml`:

```yaml
path: warehouse/lsg_warehouse.duckdb
schema: main
```

## Requirements

Install these before running the project:

- Python 3.10 or newer
- Git
- dbt with the DuckDB adapter

This repo was checked with:

- Python 3.11.9
- dbt-core 1.11.10
- dbt-duckdb 1.10.1

## First-Time Setup

Open PowerShell, then go to the folder where you want the repo.

```powershell
git clone <repo-url>
cd lsg_furniture_warehouse
```

Create and activate a Python virtual environment:

```powershell
python -m venv .venv
.\.venv\Scripts\Activate.ps1
```

If PowerShell blocks activation, run this once in the same terminal:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\.venv\Scripts\Activate.ps1
```

Install dbt and DuckDB support:

```powershell
python -m pip install --upgrade pip
python -m pip install dbt-duckdb
```

Check that dbt can read the project and connect to DuckDB:

```powershell
dbt debug --profiles-dir .
```

## Run The Project

From the `lsg_furniture_warehouse` folder, run:

```powershell
dbt build --profiles-dir .
```

This command runs the full dbt workflow:

- Loads seed CSV data
- Builds models
- Runs tests, if tests exist

If you only want to load the CSV files:

```powershell
dbt seed --profiles-dir .
```

If you only want to build the SQL models:

```powershell
dbt run --profiles-dir .
```

If you only want to run tests:

```powershell
dbt test --profiles-dir .
```

## View The Results

The DuckDB database is created here:

```text
warehouse/lsg_warehouse.duckdb
```

You can inspect it with any DuckDB-compatible tool, or by installing the DuckDB CLI.

Example DuckDB queries:

```sql
select * from mart_daily_retailer_sales;
select * from mart_product_performance;
```

## Useful dbt Commands

List all dbt resources:

```powershell
dbt ls --profiles-dir .
```

Generate dbt documentation:

```powershell
dbt docs generate --profiles-dir .
dbt docs serve --profiles-dir .
```

Clean generated dbt files:

```powershell
dbt clean
```

## Troubleshooting

If `dbt` is not recognized:

- Make sure your virtual environment is activated.
- Re-run `python -m pip install dbt-duckdb`.
- Check with `python -m pip show dbt-duckdb`.

If dbt cannot find the profile:

- Run commands from the `lsg_furniture_warehouse` folder.
- Always include `--profiles-dir .` because this repo keeps `profiles.yml` inside the project folder.

If PowerShell blocks `.venv` activation:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
```

If the warehouse looks old or incorrect:

```powershell
dbt clean
dbt build --profiles-dir .
```

## Notes For New Contributors

- Put raw CSV data in `seeds/`.
- Define raw sources in `models/raw/sources.yml`.
- Put cleaned models in `models/clean/`.
- Put business-ready reporting models in `models/marts/`.
- Run `dbt build --profiles-dir .` before opening a pull request or sharing changes.
