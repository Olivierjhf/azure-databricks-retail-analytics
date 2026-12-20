# Unity Catalog and Data Governance

## Overview

The Retail Analytics platform uses Unity Catalog as
the centralized data governance layer within Azure
Databricks.

Unity Catalog provides a unified approach to managing
data assets, metadata, access permissions, and data
lineage across the Lakehouse architecture.

The project organizes data assets according to the
Bronze, Silver, and Gold layers of the Medallion
Architecture.

## Unity Catalog Architecture

```mermaid
flowchart TD
    A[Azure Databricks Workspace] --> B[Unity Catalog Metastore]

    B --> C[Bronze Catalog]
    B --> D[Silver Catalog]
    B --> E[Gold Catalog]

    C --> F[Bronze Schema]
    D --> G[Silver Schema]
    E --> H[Gold Schema]

    F --> I[Raw Data Volume]
    F --> J[Bronze Streaming Table]

    G --> K[Refined Transactions]

    H --> L[Daily Sales]
    H --> M[Monthly Sales]
    H --> N[Product Sales]
    H --> O[Customer Sales]
    H --> P[Country Sales]
```

## Metastore Configuration

The Unity Catalog metastore serves as the centralized
metadata and governance boundary for the platform.

The metastore is assigned to the Azure Databricks
workspace.

Its responsibilities include:

- Managing catalog metadata.
- Organizing schemas and data objects.
- Managing access permissions.
- Supporting data discovery.
- Tracking supported data lineage.
- Providing centralized governance.

The Azure Databricks workspace and its assigned
metastore must be located in compatible regions.

Environment-specific metastore identifiers are omitted
from this public repository.

## Catalog Organization

The platform uses three catalogs to represent the
logical layers of the Medallion Architecture.

| Catalog | Responsibility |
|---|---|
| bronze | Raw data ingestion and preservation |
| silver | Data cleaning and transformation |
| gold | Business-ready analytical datasets |

This organization provides clear separation between
raw, refined, and analytical data assets.

## Namespace Convention

Unity Catalog uses a three-level namespace for
structured data objects.

```text
catalog.schema.table
```

Volumes use the following namespace:

```text
catalog.schema.volume
```

This naming convention supports:

- Explicit data object identification.
- Separation of data processing layers.
- Improved data discoverability.
- Simplified access management.
- Maintainable SQL pipelines.

## Bronze Layer

The Bronze catalog contains the initial ingestion
layer of the retail analytics platform.

Responsibilities include:

- Governed access to source files.
- Raw retail transaction ingestion.
- Source data preservation.
- Schema handling.
- Supporting downstream transformations.

The Bronze layer provides the foundation for the
Silver transformation pipeline.

## Silver Layer

The Silver catalog contains refined retail
transaction data.

Responsibilities include:

- Data cleansing.
- Data type standardization.
- Business rule enforcement.
- Data quality management.
- Preparation of reliable analytical records.

The Silver layer provides trusted input for the
Gold aggregation pipelines.

## Gold Layer

The Gold catalog contains business-ready
analytical datasets.

| Analytical Dataset | Business Purpose |
|---|---|
| gold_daily_sales | Daily sales performance |
| gold_monthly_sales | Monthly revenue trends |
| gold_product_sales | Product-level sales analysis |
| gold_customer_sales | Customer-level sales analysis |
| gold_country_sales | Geographic sales analysis |

These datasets support analytical SQL queries
and the Retail Analytics dashboard.

## Unity Catalog Volumes

Unity Catalog volumes provide governed access
to non-tabular data files.

The platform uses a volume to organize and
access the source retail dataset.

The standard volume path follows this format:

```text
/Volumes/<catalog>/<schema>/<volume>/
```

Volumes support:

- Governed file access.
- Source dataset organization.
- Integration with ingestion pipelines.
- Centralized permission management.
- Separation of file-based and tabular data.

## Delta Lake Integration

Delta Lake provides the storage foundation for
structured data processing within the Lakehouse.

Its capabilities include:

- ACID transactions.
- Schema enforcement.
- Schema evolution.
- Transaction history.
- Reliable data processing.
- Support for batch and streaming workloads.

Unity Catalog provides governance and metadata
management for registered Delta Lake data assets.

## Streaming Tables and Materialized Views

The platform uses Lakeflow Declarative Pipelines
to define and maintain analytical data assets.

### Streaming Tables

Streaming tables support incremental data
processing and ingestion.

Their capabilities include:

- Incremental data processing.
- Declarative pipeline definitions.
- Integration with supported streaming sources.
- Managed pipeline execution.

### Materialized Views

Materialized views persist the results of
analytical queries.

Their capabilities include:

- Precomputed analytical results.
- Simplified analytical queries.
- Managed refresh operations.
- Improved query performance for suitable workloads.
- Support for dashboard reporting.

The Gold layer provides aggregated datasets
for business intelligence and reporting.

## Access Control

Unity Catalog supports fine-grained access
control across data assets.

Common privileges include:

| Privilege | Purpose |
|---|---|
| USE CATALOG | Access objects within a catalog |
| USE SCHEMA | Access objects within a schema |
| SELECT | Read table or view data |
| MODIFY | Modify supported table data |
| CREATE TABLE | Create tables within a schema |
| CREATE VOLUME | Create volumes within a schema |
| READ VOLUME | Read files within a volume |
| WRITE VOLUME | Write files within a volume |
| EXECUTE | Execute supported functions |

Access to individual objects also requires
appropriate privileges on their parent catalogs
and schemas.

## Role-Based Access Model

The following table illustrates a recommended
access model for a production environment.

| Role | Recommended Access |
|---|---|
| Platform Administrator | Infrastructure and governance administration |
| Data Engineer | Pipeline development and data transformation |
| Data Analyst | Read access to approved analytical datasets |
| Business User | Access to approved dashboards and reports |

This model is a recommended production design
rather than a claim that all roles have been
provisioned in the portfolio environment.

## Least-Privilege Principle

Access permissions should be granted according
to operational responsibilities.

Recommended practices include:

- Granting only necessary privileges.
- Assigning permissions to groups where possible.
- Restricting access to raw data.
- Providing approved analytical access.
- Reviewing permissions periodically.
- Avoiding unnecessary administrative privileges.
- Protecting authentication credentials.

## Data Lineage

Unity Catalog supports automatic lineage
tracking for supported Databricks workloads.

The logical data flow follows the Medallion
Architecture.

```mermaid
flowchart LR
    A[Raw Retail Dataset] --> B[Bronze Transactions]
    B --> C[Silver Transactions]

    C --> D[Daily Sales]
    C --> E[Monthly Sales]
    C --> F[Product Sales]
    C --> G[Customer Sales]
    C --> H[Country Sales]

    D --> I[Retail Analytics Dashboard]
    E --> I
    F --> I
    G --> I
    H --> I
```

Data lineage supports:

- Upstream dependency identification.
- Downstream impact analysis.
- Data traceability.
- Troubleshooting.
- Data governance.
- Understanding transformation relationships.

## Governance and Data Quality

The platform combines Unity Catalog governance
with pipeline-level data quality management.

Governance establishes controlled access and
organization of data assets.

Data quality rules help ensure that processed
records satisfy defined technical and business
requirements.

Together, these capabilities support reliable
analytical data products.

## Metadata Management

Unity Catalog provides centralized metadata
management for registered data assets.

Metadata capabilities include:

- Catalog and schema definitions.
- Table and view definitions.
- Column metadata.
- Object ownership.
- Access permissions.
- Data lineage.
- Data asset discovery.

## Deployment Instructions

The following sequence provides a manual
reference for reproducing the governance
architecture.

1. Provision an Azure Databricks workspace.
2. Verify Unity Catalog availability.
3. Verify or assign a compatible metastore.
4. Configure the required storage access.
5. Create the Bronze, Silver, and Gold catalogs.
6. Create the required schemas.
7. Create the source data volume.
8. Configure appropriate access permissions.
9. Upload the retail source dataset.
10. Deploy the Bronze ingestion pipeline.
11. Deploy the Silver transformation pipeline.
12. Deploy the Gold aggregation pipeline.
13. Verify the registered data assets.
14. Review available data lineage.
15. Execute data quality validations.

## Security Considerations

Environment-specific configuration values
must be managed securely.

The public repository must not contain:

- Personal access tokens.
- Storage account access keys.
- Client secrets.
- Passwords.
- Authentication credentials.
- Private environment identifiers.

Deployment-specific values must be configured
within the target environment.

## Related Documentation

- [Azure Infrastructure](../infrastructure/README.md)
- [Pipeline Orchestration](../orchestration/README.md)
- [Pipeline SQL Definitions](../pipelines/)
- [Dashboard SQL Queries](../sql/dashboard/)

## Technologies Used

- Azure Databricks
- Unity Catalog
- Azure Data Lake Storage Gen2
- Delta Lake
- Apache Spark
- Spark SQL
- Lakeflow Declarative Pipelines
- Lakeflow Jobs
- Databricks SQL Warehouse
- Mermaid