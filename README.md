# Azure Databricks Retail Analytics

![Azure](https://img.shields.io/badge/Microsoft%20Azure-0078D4?logo=microsoftazure&logoColor=white)
![Databricks](https://img.shields.io/badge/Databricks-FF3621?logo=databricks&logoColor=white)
![SQL](https://img.shields.io/badge/Spark%20SQL-E25A1C?logo=apachespark&logoColor=white)
![Delta Lake](https://img.shields.io/badge/Delta%20Lake-003366)
![Architecture](https://img.shields.io/badge/Architecture-Medallion-gold)
![Unity Catalog](https://img.shields.io/badge/Governance-Unity%20Catalog-blue)
![Orchestration](https://img.shields.io/badge/Orchestration-Lakeflow%20Jobs-orange)

## Project Overview

This project implements an end-to-end cloud-based data
engineering and analytics platform using Azure Databricks
and Azure Data Lake Storage Gen2.

The platform transforms raw retail transaction data into
cleaned, governed, and business-ready analytical data
products using the Medallion Architecture.

The solution leverages Spark SQL, Delta Lake, Unity Catalog,
Lakeflow Declarative Pipelines, Lakeflow Jobs, streaming
tables, materialized views, and Databricks dashboards.

The project demonstrates production-oriented data engineering
practices, including cloud infrastructure configuration,
data governance, declarative data transformation, workflow
orchestration, operational reliability, and analytical
reporting.

## Business Objectives

The Retail Analytics platform is designed to support:

- Retail sales performance analysis.
- Daily and monthly revenue monitoring.
- Product performance analysis.
- Customer purchasing behavior analysis.
- Geographic sales analysis.
- Centralized and governed analytical data access.
- Repeatable data processing workflows.
- Reliable business intelligence reporting.

## Project Highlights

| Component | Implementation |
|---|---|
| Cloud Platform | Microsoft Azure |
| Cloud Storage | Azure Data Lake Storage Gen2 |
| Data Processing | Azure Databricks |
| Architecture | Bronze, Silver, and Gold |
| Transformation Language | Spark SQL |
| Storage Format | Delta Lake |
| Data Governance | Unity Catalog |
| Pipeline Framework | Lakeflow Declarative Pipelines |
| Data Processing Objects | Streaming Tables and Materialized Views |
| Orchestration | Lakeflow Jobs |
| Analytical Serving | Databricks SQL Warehouse |
| Visualization | Databricks AI/BI Dashboard |
| Version Control | Git and GitHub |

## End-to-End Architecture

```mermaid
flowchart TD
    A[Retail Transaction Dataset] --> B[Azure Data Lake Storage Gen2]
    B --> C[Unity Catalog Volume]
    C --> D[Bronze Streaming Table]
    D --> E[Silver Transformation Layer]
    E --> F[Gold Materialized Views]

    F --> G[Daily Sales]
    F --> H[Monthly Sales]
    F --> I[Product Sales]
    F --> J[Customer Sales]
    F --> K[Country Sales]

    G --> L[Databricks SQL Warehouse]
    H --> L
    I --> L
    J --> L
    K --> L

    L --> M[Retail Analytics Dashboard]

    N[Lakeflow Jobs] -. Orchestrates .-> D
    N -. Orchestrates .-> E
    N -. Orchestrates .-> F

    O[Unity Catalog] -. Governance .-> D
    O -. Governance .-> E
    O -. Governance .-> F

    style D fill:#CD7F32,color:#FFFFFF
    style E fill:#C0C0C0,color:#000000
    style F fill:#FFD700,color:#000000
```

## Technology Stack

| Technology | Purpose |
|---|---|
| Microsoft Azure | Cloud infrastructure |
| Azure Data Lake Storage Gen2 | Cloud data storage |
| Azure Databricks | Data engineering and analytics |
| Apache Spark | Distributed data processing |
| Spark SQL | Declarative data transformations |
| Delta Lake | Reliable lakehouse storage |
| Unity Catalog | Centralized governance and metadata management |
| Lakeflow Declarative Pipelines | Declarative pipeline development |
| Lakeflow Jobs | Workflow orchestration |
| Streaming Tables | Incremental data ingestion and processing |
| Materialized Views | Business-ready analytical aggregations |
| Databricks SQL Warehouse | Analytical query execution |
| Databricks AI/BI Dashboard | Business intelligence visualization |
| Git | Source code version control |
| GitHub | Project documentation and source code hosting |
| Visual Studio Code | Local repository development |
| Mermaid | Architecture and workflow diagrams |

## Dataset

The project uses historical online retail transaction
data containing invoice-level product line items.

The source data includes retail transaction attributes
such as:

| Attribute | Description |
|---|---|
| Invoice | Transaction or invoice identifier |
| StockCode | Product identifier |
| Description | Product description |
| Quantity | Transaction quantity |
| InvoiceDate | Transaction date and time |
| Price | Unit price |
| Customer ID | Customer identifier |
| Country | Customer country |

Source column names may be standardized during
pipeline processing.

The dataset supports multiple analytical use cases,
including sales trends, product performance, customer
analysis, and geographic reporting.

### Dataset Characteristics

The source data contains real-world data quality
considerations, including:

- Missing customer identifiers.
- Repeated invoice identifiers.
- Multiple products within a single invoice.
- Returns and cancellations.
- Transaction quantity variations.
- Product description inconsistencies.

These characteristics provide realistic opportunities
for data cleansing, transformation, validation, and
business rule implementation.

## Azure Infrastructure

The platform uses Microsoft Azure infrastructure
to support cloud-based data storage and processing.

### Infrastructure Components

- Azure Resource Group.
- Azure Data Lake Storage Gen2.
- Azure Storage Containers.
- Azure Databricks Workspace.
- Unity Catalog Metastore.
- Unity Catalog Catalogs and Schemas.
- Unity Catalog Volumes.
- Databricks Compute Resources.
- Databricks SQL Warehouse.

The infrastructure was configured manually as part of
the project implementation.

Detailed infrastructure configuration and deployment
guidance are available in the following document:

[Azure Infrastructure Documentation](infrastructure/README.md)

## Medallion Architecture

The project follows the Medallion Architecture,
organizing data into three processing layers.

```mermaid
flowchart LR
    A[Raw Data] --> B[Bronze]
    B --> C[Silver]
    C --> D[Gold]
    D --> E[Business Intelligence]

    style B fill:#CD7F32,color:#FFFFFF
    style C fill:#C0C0C0,color:#000000
    style D fill:#FFD700,color:#000000
```

### Bronze Layer

The Bronze layer is responsible for raw data ingestion
and source data preservation.

Responsibilities include:

- Ingesting retail transaction data.
- Preserving source transaction attributes.
- Supporting incremental ingestion.
- Providing source data traceability.
- Supporting schema and ingestion validation.
- Providing reliable input for downstream transformations.

Pipeline source:

[pipelines/bronze/bronze_retail_transactions.sql](pipelines/bronze/bronze_retail_transactions.sql)

### Silver Layer

The Silver layer transforms raw retail transactions
into cleaned and standardized data.

Responsibilities include:

- Data cleansing.
- Data type standardization.
- Business rule implementation.
- Invalid record handling.
- Transaction attribute transformation.
- Revenue calculation.
- Preparation of analytical data.

Pipeline source:

[pipelines/silver/silver_retail_transactions.sql](pipelines/silver/silver_retail_transactions.sql)

### Gold Layer

The Gold layer provides business-ready analytical
data products derived from Silver transactions.

The analytical data products support reporting,
business intelligence, and sales performance analysis.

| Data Product | Business Purpose |
|---|---|
| Daily Sales | Daily sales performance and revenue trends |
| Monthly Sales | Monthly revenue and sales analysis |
| Product Sales | Product performance and revenue contribution |
| Customer Sales | Customer purchasing and sales analysis |
| Country Sales | Geographic revenue and sales performance |

Gold pipeline sources:

- [Daily Sales](pipelines/gold/gold_daily_sales.sql)
- [Monthly Sales](pipelines/gold/gold_monthly_sales.sql)
- [Product Sales](pipelines/gold/gold_product_sales.sql)
- [Customer Sales](pipelines/gold/gold_customer_sales.sql)
- [Country Sales](pipelines/gold/gold_country_sales.sql)

## Lakeflow Declarative Pipelines

The platform uses Lakeflow Declarative Pipelines
to define data transformations using Spark SQL.

Declarative pipelines allow data engineers to
describe the desired data processing results while
Databricks manages pipeline execution and dependencies
within each pipeline.

### Pipeline Organization

| Pipeline | Responsibility |
|---|---|
| Bronze Pipeline | Source data ingestion |
| Silver Pipeline | Data cleansing and transformation |
| Gold Pipeline | Analytical aggregations |

The pipeline implementation separates ingestion,
transformation, and analytical serving responsibilities.

## Streaming Tables and Materialized Views

### Streaming Tables

Streaming tables support incremental data ingestion
and processing.

They provide capabilities for:

- Incremental processing.
- Persistent processing state.
- Integration with Delta Lake.
- Managed pipeline execution.
- Efficient processing of newly available records.

### Materialized Views

Materialized views provide persisted analytical
query results for downstream reporting.

The Gold layer uses materialized views to support
business-ready sales aggregations.

Benefits include:

- Simplified analytical queries.
- Reusable business metrics.
- Managed refresh operations.
- Reduced repeated transformation logic.
- Integration with Databricks SQL dashboards.

## Unity Catalog and Data Governance

Unity Catalog provides centralized governance
and metadata management for the platform.

The project organizes data assets into separate
Bronze, Silver, and Gold catalogs.

```mermaid
flowchart TD
    A[Unity Catalog Metastore] --> B[Bronze Catalog]
    A --> C[Silver Catalog]
    A --> D[Gold Catalog]

    B --> E[Bronze Schema]
    C --> F[Silver Schema]
    D --> G[Gold Schema]

    E --> H[Raw Data Assets]
    F --> I[Cleaned Data Assets]
    G --> J[Analytical Data Assets]
```

### Governance Capabilities

- Centralized metadata management.
- Catalog and schema organization.
- Governed access to data assets.
- Unity Catalog Volumes.
- Data lineage.
- Permission management.
- Separation of data processing layers.

The governance documentation also describes
recommended role-based access and least-privilege
security practices.

[Unity Catalog and Data Governance Documentation](unity_catalog/README.md)

## Workflow Orchestration

The platform uses Databricks Lakeflow Jobs
to orchestrate the end-to-end data engineering
workflow.

### Workflow Architecture

```mermaid
flowchart LR
    A[Bronze Ingestion] --> B[Silver Transformation]
    B --> C[Gold Aggregation]
    C --> D[Analytical Data Products]

    style A fill:#CD7F32,color:#FFFFFF
    style B fill:#C0C0C0,color:#000000
    style C fill:#FFD700,color:#000000
```

### Job Configuration

| Property | Configuration |
|---|---|
| Job Name | retail_analytics_job |
| Orchestration Engine | Lakeflow Jobs |
| Total Tasks | 3 |
| Maximum Concurrent Runs | 1 |
| Queue Enabled | True |
| Performance Target | STANDARD |
| Schedule | Daily at 2:00 AM |
| Time Zone | America/Chicago |
| Schedule Status | PAUSED |

The schedule is paused in the exported configuration
to prevent unintended automatic execution and
unnecessary cloud resource consumption.

### Failure Handling and Reliability

| Configuration | Value |
|---|---|
| Maximum Retries | 2 per task |
| Minimum Retry Interval | 60 seconds |
| Retry on Timeout | Disabled |
| Task Timeout | 30 minutes |
| Duration Health Threshold | 10 minutes |
| Dependency Condition | ALL_SUCCESS |

Downstream pipeline tasks depend on successful
completion of their upstream dependencies.

The job configuration uses environment-specific
pipeline ID placeholders that must be replaced
before deployment.

### Orchestration Resources

- [Job Configuration](orchestration/retail_analytics_job.json)
- [Pipeline Orchestration Documentation](orchestration/README.md)

## Data Quality and Validation

Data quality considerations are incorporated
throughout the Medallion Architecture.

| Layer | Validation Focus |
|---|---|
| Bronze | Source ingestion, schema, record counts, rescued data |
| Silver | Cleansing, null values, business rules, data types |
| Gold | Aggregation integrity, revenue reconciliation, analytical consistency |

The validation strategy addresses:

- Source data completeness.
- Schema consistency.
- Required attribute validation.
- Duplicate detection.
- Transaction business rules.
- Record count reconciliation.
- Revenue reconciliation.
- Analytical aggregation integrity.
- Pipeline execution monitoring.

Expected validation results are distinguished from
measured execution results.

A standalone automated validation framework is
identified as a future enhancement.

[Data Quality and Validation Documentation](validation/README.md)

## Retail Analytics Dashboard

The project includes a Databricks AI/BI dashboard
that consumes analytical data products from the
Gold layer.

The dashboard provides business intelligence
capabilities for retail sales analysis.

### Dashboard Overview

![Retail Analytics Dashboard](docs/screenshots/dashboard_overview.png)

### Product Revenue Analysis

![Product Revenue Analysis](docs/screenshots/dashboard_product_revenue.png)

### Analytical Use Cases

- Daily sales trends.
- Monthly revenue trends.
- Product revenue contribution.
- Customer sales analysis.
- Country-level sales analysis.
- Retail performance monitoring.

### Dashboard Resources

- [Dashboard Configuration](dashboard/retail_analytics.lvdash.json)
- [Dashboard SQL Queries](sql/dashboard/)
- [Dashboard Screenshots](docs/screenshots/)

## Repository Structure

```text
azure-databricks-retail-analytics/
|
|-- dashboard/
|   `-- retail_analytics.lvdash.json
|
|-- docs/
|   `-- screenshots/
|       |-- dashboard_overview.png
|       `-- dashboard_product_revenue.png
|
|-- infrastructure/
|   `-- README.md
|
|-- orchestration/
|   |-- README.md
|   `-- retail_analytics_job.json
|
|-- pipelines/
|   |-- bronze/
|   |   `-- bronze_retail_transactions.sql
|   |
|   |-- silver/
|   |   `-- silver_retail_transactions.sql
|   |
|   `-- gold/
|       |-- gold_country_sales.sql
|       |-- gold_customer_sales.sql
|       |-- gold_daily_sales.sql
|       |-- gold_monthly_sales.sql
|       `-- gold_product_sales.sql
|
|-- sql/
|   `-- dashboard/
|       |-- country_sales.sql
|       |-- customer_sales.sql
|       |-- daily_sales.sql
|       |-- monthly_sales.sql
|       |-- product_sales.sql
|       `-- product_sales_clean.sql
|
|-- unity_catalog/
|   `-- README.md
|
|-- validation/
|   `-- README.md
|
|-- .gitignore
`-- README.md
```

## Deployment Guide

### Prerequisites

- An active Microsoft Azure subscription.
- Access to Azure Databricks.
- Azure Data Lake Storage Gen2.
- Appropriate Azure and Databricks permissions.
- Unity Catalog-enabled Databricks workspace.
- Access to the retail transaction dataset.
- Databricks compute resources.
- Databricks SQL Warehouse.

### Deployment Sequence

1. Create the required Azure infrastructure.
2. Configure Azure Data Lake Storage Gen2.
3. Create or configure the Azure Databricks workspace.
4. Configure Unity Catalog and storage access.
5. Create the Bronze, Silver, and Gold catalogs.
6. Create the required schemas and volumes.
7. Prepare and upload the source retail dataset.
8. Configure the Bronze declarative pipeline.
9. Configure the Silver declarative pipeline.
10. Configure the Gold declarative pipeline.
11. Execute and validate the individual pipelines.
12. Configure the Lakeflow Jobs workflow.
13. Replace environment-specific pipeline ID placeholders.
14. Execute and validate the orchestration workflow.
15. Configure the Databricks SQL Warehouse.
16. Import and configure the analytical dashboard.
17. Validate analytical results and dashboard queries.

Environment-specific resource names, storage paths,
permissions, pipeline identifiers, and dashboard
connections must be configured for the target workspace.

## Security Considerations

The project follows security-conscious development
and documentation practices.

Security considerations include:

- Avoiding hardcoded credentials.
- Protecting Azure access keys and secrets.
- Avoiding exposure of personal access tokens.
- Using governed data access through Unity Catalog.
- Applying least-privilege access principles.
- Separating environment-specific identifiers from
  reusable project configuration.
- Reviewing repository contents before public publishing.

## Cost Management

Cloud resource consumption should be managed carefully
throughout development and testing.

Recommended cost management practices include:

- Stopping unused compute resources.
- Configuring appropriate warehouse auto-stop settings.
- Pausing unnecessary scheduled jobs.
- Monitoring Azure resource consumption.
- Selecting compute resources appropriate for the workload.
- Reviewing Databricks usage and Azure billing.

## Engineering Skills Demonstrated

This project demonstrates practical skills in:

### Cloud Data Engineering

- Microsoft Azure infrastructure configuration.
- Azure Data Lake Storage Gen2.
- Azure Databricks workspace configuration.
- Cloud-based data processing.
- Lakehouse architecture.

### Data Processing and Transformation

- Spark SQL.
- Apache Spark.
- Declarative data pipelines.
- Incremental data processing.
- Streaming tables.
- Materialized views.
- Data cleansing and transformation.
- Analytical aggregation.

### Data Architecture and Governance

- Medallion Architecture.
- Delta Lake.
- Unity Catalog.
- Catalog and schema organization.
- Data lineage.
- Governed data access.

### Workflow Orchestration

- Databricks Lakeflow Jobs.
- Task dependency management.
- Workflow scheduling.
- Retry configuration.
- Timeout configuration.
- Operational health monitoring.

### Analytics and Business Intelligence

- Analytical SQL queries.
- Business metric development.
- Revenue analysis.
- Product performance analysis.
- Customer analysis.
- Geographic sales analysis.
- Databricks AI/BI dashboards.

### Software Engineering Practices

- Modular repository organization.
- Configuration management.
- Technical documentation.
- Architecture diagrams.
- Version control.
- Reproducible deployment guidance.

## Project Limitations

This project is a production-oriented portfolio
implementation rather than a fully deployed
enterprise production system.

Current limitations include:

- Manual Azure infrastructure deployment.
- Environment-specific pipeline configuration.
- Historical retail transaction data.
- No standalone automated data quality test suite.
- No automated CI/CD deployment workflow.
- No dedicated production monitoring and alerting platform.

These limitations provide opportunities for
future engineering enhancements.

## Future Enhancements

Potential enhancements include:

- Infrastructure as Code using Terraform or Bicep.
- Databricks Declarative Automation Bundles.
- GitHub Actions CI/CD workflows.
- Automated SQL data quality testing.
- Automated revenue reconciliation.
- Centralized validation result storage.
- Advanced pipeline observability.
- Environment-specific development and production deployments.
- Automated security and configuration validation.
- Integration with additional retail data sources.

## Project Documentation

| Documentation | Description |
|---|---|
| [Azure Infrastructure](infrastructure/README.md) | Cloud infrastructure and deployment guidance |
| [Unity Catalog](unity_catalog/README.md) | Data governance and catalog organization |
| [Pipeline Orchestration](orchestration/README.md) | Workflow configuration and operational reliability |
| [Data Quality and Validation](validation/README.md) | Validation strategy and quality considerations |

## Conclusion

The Azure Databricks Retail Analytics project
demonstrates an end-to-end cloud data engineering
solution that integrates cloud storage, distributed
data processing, declarative pipelines, data
governance, workflow orchestration, and business
intelligence.

By combining Azure Databricks, Spark SQL, Delta Lake,
Unity Catalog, and Lakeflow, the project illustrates
how raw retail transaction data can be transformed
into governed and business-ready analytical
data products.
