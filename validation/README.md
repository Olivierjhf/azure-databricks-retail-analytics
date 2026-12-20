# Data Quality and Validation

## Overview

The Retail Analytics platform incorporates data quality
and validation practices throughout the Bronze, Silver,
and Gold layers of the Medallion Architecture.

The objective is to ensure that retail data is accurate,
consistent, reliable, and suitable for analytical reporting
and business decision-making.

## Validation Architecture

```mermaid
flowchart TD
    A[Raw Retail Data] --> B[Bronze Layer]
    B --> C[Ingestion Validation]
    C --> D[Silver Layer]
    D --> E[Data Cleansing and Validation]
    E --> F[Gold Layer]
    F --> G[Business Metric Validation]
    G --> H[Analytics Dashboard]
```

## Data Quality Dimensions

| Dimension | Description |
|---|---|
| Completeness | Required business attributes are populated |
| Accuracy | Values satisfy defined business rules |
| Consistency | Data remains consistent across pipeline layers |
| Validity | Records conform to expected formats and constraints |
| Uniqueness | Unintended duplicate records are identified |
| Integrity | Relationships and aggregations remain reliable |
| Timeliness | Pipeline execution meets operational expectations |

## Bronze Layer Validation

The Bronze layer preserves source retail transactions
and provides the foundation for downstream processing.

### Validation Objectives

- Verify successful source data ingestion.
- Confirm expected source schema.
- Validate source record counts.
- Identify missing invoice identifiers.
- Detect rescued records and schema inconsistencies.
- Preserve source data for traceability.

### Expected Results

| Validation Check | Expected Result |
|---|---|
| Source ingestion | Successful |
| Schema validation | Expected columns present |
| Missing invoice identifiers | 0 |
| Rescued records | 0 |
| Record count reconciliation | Consistent with source |

## Silver Layer Validation

The Silver layer transforms raw retail transactions
into cleaned and standardized analytical data.

### Validation Objectives

- Validate required business attributes.
- Standardize data types.
- Identify unintended duplicate transactions.
- Validate transaction quantities.
- Validate unit prices.
- Identify invalid transaction dates.
- Apply appropriate business filtering rules.
- Validate calculated transaction revenue.

### Business Rules

| Attribute | Validation Rule |
|---|---|
| Invoice identifier | Must not be null |
| Product identifier | Must not be null for product-level analysis |
| Quantity | Must comply with transaction business rules |
| Unit price | Must comply with pricing business rules |
| Invoice date | Must contain a valid transaction date |
| Revenue | Must reconcile with quantity and unit price |
| Country | Must be suitable for geographic reporting |

Returns, cancellations, and missing customer identifiers
must be handled according to the documented business
transformation rules.

Not every repeated invoice identifier represents a
duplicate because a single invoice can contain multiple
product line items.

## Gold Layer Validation

The Gold layer contains business-ready analytical
aggregations derived from validated Silver data.

### Analytical Data Products

| Data Product | Validation Objective |
|---|---|
| Daily Sales | Validate daily revenue and transaction metrics |
| Monthly Sales | Validate monthly revenue aggregation |
| Product Sales | Validate product-level performance metrics |
| Customer Sales | Validate customer-level aggregations |
| Country Sales | Validate geographic sales aggregations |

### Validation Objectives

- Verify successful creation of analytical data products.
- Validate aggregation logic.
- Detect duplicate aggregation keys.
- Validate calculated business metrics.
- Reconcile revenue with eligible Silver transactions.
- Verify consistency across analytical data products.
- Confirm dashboard query compatibility.

## Record Count Reconciliation

Record count reconciliation helps identify unexpected
data loss or duplication during pipeline execution.

The following relationships are evaluated:

- Source records compared with Bronze records.
- Bronze records compared with Silver records.
- Silver records compared with Gold aggregation inputs.

Bronze and Silver record counts may differ because of
intentional cleansing, filtering, or deduplication.

Gold record counts are expected to differ from Silver
record counts because Gold data products contain
aggregated business metrics.

## Revenue Reconciliation

Revenue reconciliation ensures that analytical
aggregations accurately represent eligible retail
transactions.

The fundamental transaction revenue calculation is:

```sql
quantity * unit_price
```

Revenue totals should be compared using equivalent
filters, date ranges, and business rules.

Customer-level totals may differ from overall revenue
when transactions without customer identifiers are
excluded.

Returns and cancellations must be treated consistently
when comparing revenue across analytical data products.

## Duplicate Detection

Duplicate detection is important for preventing
unintended inflation of analytical metrics.

Validation should distinguish between:

- Duplicate source records.
- Legitimate repeated invoice identifiers.
- Multiple product line items within an invoice.
- Duplicate Gold aggregation keys.

Gold aggregation keys should be unique at the
defined grain of each analytical data product.

## Null Value Validation

Null value validation identifies missing information
that may affect downstream analytical processing.

Required attributes should be evaluated according to
their business purpose.

Missing customer identifiers do not necessarily make
a retail transaction invalid for overall sales reporting.

Customer-specific analytical data products should
apply appropriate customer eligibility rules.

## Schema Validation

Schema validation ensures that source and transformed
data conform to expected structural requirements.

Validation considerations include:

- Column names.
- Data types.
- Required attributes.
- Unexpected source columns.
- Rescued data.
- Schema evolution.

## Pipeline Execution Validation

The Bronze, Silver, and Gold pipelines are orchestrated
using Databricks Lakeflow Jobs.

```mermaid
flowchart TD
    A[Bronze Ingestion] --> B{Successful?}
    B -->|Yes| C[Silver Transformation]
    B -->|No| D[Failure Handling]
    C --> E{Successful?}
    E -->|Yes| F[Gold Aggregation]
    E -->|No| D
    F --> G{Successful?}
    G -->|Yes| H[Workflow Complete]
    G -->|No| D
```

Downstream tasks are configured to execute only after
their upstream dependencies complete successfully.

## Operational Reliability

The orchestration configuration includes operational
controls designed to improve pipeline reliability.

| Configuration | Value |
|---|---|
| Maximum retries per task | 2 |
| Minimum retry interval | 60 seconds |
| Retry on timeout | Disabled |
| Task timeout | 1800 seconds |
| Task duration health threshold | 600 seconds |
| Maximum concurrent job runs | 1 |
| Task dependency condition | ALL_SUCCESS |
| Job queue | Enabled |

These controls support failure recovery, dependency
management, and operational monitoring.

## Data Quality Monitoring

Data quality monitoring should include:

- Pipeline execution status.
- Pipeline execution duration.
- Failed task identification.
- Unexpected record count changes.
- Schema inconsistencies.
- Data quality rule violations.
- Unexpected changes in business metrics.

Databricks pipeline monitoring and Lakeflow Jobs
provide operational visibility into pipeline execution.

## Dashboard Validation

The analytical dashboard consumes business-ready
data products from the Gold layer.

Dashboard validation includes:

- Successful execution of dashboard SQL queries.
- Verification of analytical data availability.
- Validation of revenue metrics.
- Verification of product sales reporting.
- Verification of customer sales reporting.
- Verification of country sales reporting.
- Verification of daily and monthly sales trends.

## Validation Results

The project includes successful pipeline execution
and analytical dashboard development.

Detailed validation results should be recorded using
actual SQL query outputs and pipeline execution metrics.

Expected results must not be represented as measured
results without supporting execution evidence.

## Validation Limitations

This document describes the project's validation
strategy and operational controls.

Documentation alone does not constitute an automated
data quality testing framework.

Additional production enhancements may include:

- Automated SQL validation scripts.
- Automated data quality assertions.
- Historical validation result storage.
- Revenue reconciliation alerts.
- Data quality monitoring dashboards.
- Continuous integration testing.
- Automated regression testing.

## Related Documentation

- [Azure Infrastructure](../infrastructure/README.md)
- [Unity Catalog and Data Governance](../unity_catalog/README.md)
- [Pipeline Orchestration](../orchestration/README.md)
- [Main Project Documentation](../README.md)

## Technologies Used

- Azure Databricks
- Azure Data Lake Storage Gen2
- Unity Catalog
- Delta Lake
- Apache Spark
- Spark SQL
- Lakeflow Declarative Pipelines
- Lakeflow Jobs
- Databricks SQL Warehouse
- Mermaid
