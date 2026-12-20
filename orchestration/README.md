
# Pipeline Orchestration

## Overview

The Retail Analytics platform uses Azure Databricks Lakeflow Jobs
to orchestrate the end-to-end data engineering workflow across
the Bronze, Silver, and Gold layers of the Medallion Architecture.

The orchestration ensures sequential execution, dependency
management, failure handling, and operational monitoring.

## Job Configuration

| Property | Value |
|---|---|
| Job Name | retail_analytics_job |
| Orchestration Engine | Databricks Lakeflow Jobs |
| Maximum Concurrent Runs | 1 |
| Queue Enabled | True |
| Performance Target | STANDARD |
| Total Tasks | 3 |
| Job-Level Timeout | Unlimited |

## Workflow Architecture

```mermaid
flowchart TD
    A[Lakeflow Jobs Scheduler] --> B[Bronze Ingestion]
    B --> C[Silver Transformation]
    C --> D[Gold Aggregation]
    D --> E[Databricks SQL Analytics Dashboard]

    style A fill:#2563eb,color:#fff
    style B fill:#cd7f32,color:#fff
    style C fill:#c0c0c0,color:#000
    style D fill:#ffd700,color:#000
    style E fill:#16a34a,color:#fff
```

The dashboard consumes Gold-layer data and is not a separate
task within the orchestration job.

## Task Dependencies

| Task | Dependency | Execution Condition |
|---|---|---|
| bronze_ingestion | None | ALL_SUCCESS |
| silver_transformation | bronze_ingestion | ALL_SUCCESS |
| gold_aggregation | silver_transformation | ALL_SUCCESS |

Downstream tasks execute only when their upstream dependencies
complete successfully.

## Pipeline Responsibilities

### Bronze Ingestion

- Ingests raw retail transaction data.
- Uses a declarative streaming table.
- Preserves source data for downstream processing.

### Silver Transformation

- Cleans and standardizes retail transaction records.
- Applies business transformation rules.
- Enforces data quality requirements.
- Produces curated transaction data.

### Gold Aggregation

Produces five business-ready materialized views:

- country_sales
- customer_sales
- daily_sales
- monthly_sales
- product_sales

These views support analytical reporting and business intelligence.

## Scheduling Configuration

| Property | Value |
|---|---|
| Frequency | Daily |
| Scheduled Time | 02:00 AM |
| Time Zone | America/Chicago |
| Quartz Cron Expression | 0 0 2 * * ? |
| Schedule Status | PAUSED |

The schedule is paused to prevent unnecessary cloud compute
costs while the project is not actively being used.

The workflow can be triggered manually when required.

## Retry and Failure Handling

All three pipeline tasks use the following configuration:

| Property | Value |
|---|---|
| Maximum Retries | 2 |
| Minimum Retry Interval | 60 seconds |
| Retry on Timeout | False |
| Task Timeout | 30 minutes |
| Execution Condition | ALL_SUCCESS |

These settings provide resilience against transient failures
while preventing unsuccessful upstream tasks from triggering
dependent downstream tasks.

## Health Monitoring

Each task has a runtime health monitoring rule.

| Property | Value |
|---|---|
| Metric | RUN_DURATION_SECONDS |
| Operator | GREATER_THAN |
| Threshold | 600 seconds |

Tasks exceeding 10 minutes are flagged by the configured
duration health rule.

The health threshold is separate from the 30-minute task
execution timeout.

## Notifications

The job configuration includes email notifications for:

- Successful job execution.
- Failed job execution.

Personal email addresses have been replaced with placeholder
values in the public repository.

## Execution Results

The orchestration workflow was successfully executed and
verified in Azure Databricks.

| Execution | Duration | Status |
|---|---|---|
| Run 1 | 6 minutes 53 seconds | Succeeded |
| Run 2 | 6 minutes 41 seconds | Succeeded |

All three pipeline tasks completed successfully during both runs.

## Deployment Instructions

The exported job configuration is available in:

`retail_analytics_job.json`

Before deploying the configuration to another Databricks
workspace:

1. Create the required Azure infrastructure.
2. Configure Unity Catalog and storage access.
3. Deploy the Bronze, Silver, and Gold pipelines.
4. Replace the following pipeline ID placeholders:
   - `<BRONZE_PIPELINE_ID>`
   - `<SILVER_PIPELINE_ID>`
   - `<GOLD_PIPELINE_ID>`
5. Replace placeholder notification email addresses.
6. Create the job using the Databricks CLI or Jobs API.
7. Execute the workflow manually to verify functionality.
8. Enable the schedule when recurring execution is required.

## Security and Portability

Environment-specific pipeline identifiers and personal email
addresses have been replaced with placeholders.

Credentials and authentication tokens must be managed securely
outside the public repository.

The exported JSON serves as a reusable configuration template
and requires environment-specific configuration before deployment.

## Cost Management

The following measures help control cloud resource consumption:

- Paused automatic scheduling.
- Manual execution when required.
- Standard performance target.
- Maximum of one concurrent job run.
- Task-level execution timeouts.
- Runtime health monitoring.

## Technologies Used

- Microsoft Azure
- Azure Databricks
- Lakeflow Jobs
- Lakeflow Spark Declarative Pipelines
- Unity Catalog
- Delta Lake
- Spark SQL
- JSON
- Mermaid
