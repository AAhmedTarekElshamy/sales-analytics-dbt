# sales-analytics-dbt

A simple dbt project on BigQuery that transforms raw sales data into analysis-ready layers.

## Overview

Raw data lives in the `raw_sales` table (1 million randomly generated sales rows). The project cleans and aggregates it in two steps:

```
raw_sales  →  stg_sales (view)  →  fct_daily_revenue (table)
   source()          ref()
```

## Models

- **`models/staging/stg_sales.sql`** (view): Reads from `raw_sales` via `source()` and adds a `partition_group` column using a macro.
- **`models/marts/fct_daily_revenue.sql`** (table): Aggregates order count and revenue by `order_date`, reading from `stg_sales` via `ref()`.
- **`models/sources.yml`**: Defines the `raw_data.raw_sales` source.

## Macros

- **`macros/dynamic_partition.sql`**: Labels each row as `recent` or `historical` based on the last 30 days from the latest date in the data.

## Tests

- **`tests/sales_tst.yml`**: Checks that `total_orders` in `fct_daily_revenue` and `country` in `stg_sales` contain no null values (`not_null`).

## Running the Project

The project connects to BigQuery via `oauth`. You need the Google Cloud CLI installed and authenticated with `gcloud auth application-default login`.

```bash
dbt debug                      # Verify the connection
dbt run                        # Run the models
dbt test                       # Run the tests
dbt docs generate              # Generate the docs
dbt docs serve --port 8082     # View the docs at http://localhost:8082
```

## Requirements

- Python 3.13
- `dbt-bigquery`
- Google Cloud CLI (`gcloud`)
