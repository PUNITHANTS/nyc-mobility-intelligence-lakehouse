
# NYC Mobility Intelligence Lakehouse Architecture

## Architecture Overview

```mermaid
flowchart TD
    A[NYC TLC Yellow Taxi]
    B[NYC TLC Green Taxi]
    C[Citi Bike Trip Data]
    D[Taxi Zone Lookup]

    A --> E[Bronze Layer]
    B --> E
    C --> E
    D --> E

    C --> F[Auto Loader]
    F --> E

    E --> G[Silver Layer]
    G --> H[Gold Layer]

    H --> I[Databricks SQL]
    I --> J[NYC Mobility Intelligence Dashboard]

    K[Lakeflow Jobs] -. Orchestrates .-> E
    K -.-> G
    K -.-> H

    L[Delta Lake] --- E
    L --- G
    L --- H
```

## Technologies

- Databricks Free Edition
- PySpark and Spark SQL
- Delta Lake
- Unity Catalog
- Auto Loader and Structured Streaming
- Lakeflow Jobs
- Databricks SQL Dashboards
