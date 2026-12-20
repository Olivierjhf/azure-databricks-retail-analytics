# Azure Infrastructure

## Overview

The Retail Analytics platform is built on Microsoft Azure
and Azure Databricks using a cloud-based Lakehouse
architecture.

The infrastructure supports data ingestion, storage,
transformation, governance, orchestration, and analytical
reporting.

## Azure Resources

| Resource | Purpose |
|---|---|
| Azure Resource Group | Logical organization of Azure resources |
| Azure Storage Account | Cloud-based data storage |
| Azure Data Lake Storage Gen2 | Scalable hierarchical data storage |
| Storage Containers | Separation of storage responsibilities |
| Azure Databricks Workspace | Data engineering and analytics |
| Unity Catalog | Centralized data governance |
| SQL Warehouse | Analytical query execution and dashboard serving |
| Lakeflow Declarative Pipelines | Data ingestion and transformation |
| Lakeflow Jobs | Workflow orchestration and monitoring |

## Infrastructure Architecture

```mermaid
flowchart TD
    A[Microsoft Azure] --> B[Resource Group]
    B --> C[ADLS Gen2 Storage Account]
    B --> D[Azure Databricks Workspace]

    C --> E[Storage Containers]
    E --> F[Raw Retail Dataset]

    D --> G[Unity Catalog]
    G --> H[Bronze Layer]
    H --> I[Silver Layer]
    I --> J[Gold Layer]

    F --> H

    D --> K[Lakeflow Jobs]
    K --> H
    K --> I
    K --> J

    J --> L[SQL Warehouse]
    L --> M[Retail Analytics Dashboard]
```

## Azure Region

The Azure infrastructure is deployed in the East US region.

| Property | Value |
|---|---|
| Cloud Provider | Microsoft Azure |
| Azure Region | East US |
| Region Identifier | eastus |
| Storage Service | ADLS Gen2 |
| Processing Platform | Azure Databricks |
| Architecture | Lakehouse |

## Storage Architecture

Azure Data Lake Storage Gen2 provides scalable cloud
storage for the retail analytics platform.

The storage account uses a hierarchical namespace to
support data lake workloads and directory-based
organization.

Storage containers provide logical separation of data
storage responsibilities.

The platform uses Unity Catalog volumes for governed
access to source files and Delta Lake tables for
structured analytical data.

## Medallion Architecture

The platform implements three logical data layers.

### Bronze Layer

- Ingests raw retail transaction records.
- Preserves source data for downstream processing.
- Supports traceability and data inspection.

### Silver Layer

- Cleans and standardizes retail transaction records.
- Applies data quality and transformation rules.
- Produces refined data for analytical processing.

### Gold Layer

- Produces business-ready analytical datasets.
- Supports daily and monthly sales reporting.
- Supports product, customer, and country-level analytics.
- Provides datasets for the retail analytics dashboard.

## Data Governance

Unity Catalog provides centralized governance across
the Lakehouse architecture.

Governance capabilities include:

- Catalog and schema organization.
- Governed access to tables and volumes.
- Fine-grained access permissions.
- Centralized metadata management.
- Data lineage and discoverability.

## Security Considerations

The infrastructure follows recommended cloud security
practices, including:

- Role-based access control.
- Least-privilege access.
- Separation of storage and compute responsibilities.
- Centralized data governance.
- Secure management of authentication credentials.
- Avoidance of hardcoded secrets in source code.

Environment-specific identifiers and authentication
credentials are not included in this public repository.

## Compute Architecture

Azure Databricks provides the compute capabilities
required for data ingestion, transformation, and analytics.

| Compute Component | Responsibility |
|---|---|
| Pipeline Compute | Bronze, Silver, and Gold processing |
| SQL Warehouse | Analytical queries and dashboard execution |
| Lakeflow Jobs | Workflow coordination and scheduling |

## Workflow Orchestration

Lakeflow Jobs coordinates the sequential execution of
the Medallion Architecture.

The workflow includes:

- Bronze ingestion.
- Silver transformation.
- Gold aggregation.
- Task dependency management.
- Retry configuration.
- Execution timeout management.
- Health monitoring.
- Notification configuration.

For additional details, see the
[Orchestration Documentation](../orchestration/README.md).

## Cost Management

Recommended cost management practices include:

- Stopping unused compute resources.
- Configuring SQL Warehouse auto-stop.
- Monitoring Azure resource consumption.
- Monitoring Databricks compute usage.
- Pausing scheduled workflows when not required.
- Selecting compute resources appropriate for workload size.

## Deployment Prerequisites

The following resources and permissions are required
to reproduce the infrastructure:

1. An active Microsoft Azure subscription.
2. An Azure Resource Group.
3. An ADLS Gen2 storage account.
4. Appropriate storage containers.
5. An Azure Databricks workspace.
6. A Unity Catalog metastore assigned to the workspace.
7. Required storage and Unity Catalog permissions.
8. Pipeline compute resources.
9. A Databricks SQL Warehouse.

## Deployment Sequence

1. Create the Azure Resource Group.
2. Create the ADLS Gen2 storage account.
3. Create the required storage containers.
4. Provision the Azure Databricks workspace.
5. Configure storage access and permissions.
6. Configure Unity Catalog.
7. Create catalogs, schemas, and volumes.
8. Upload the source retail dataset.
9. Deploy the Medallion pipelines.
10. Configure Lakeflow Jobs.
11. Configure the SQL Warehouse.
12. Deploy the retail analytics dashboard.
13. Execute data quality validations.

## Reproducibility

Resource names, storage paths, pipeline identifiers,
and authentication settings must be configured according
to the target Azure environment.

This document provides a manual infrastructure deployment
reference rather than an automated Infrastructure as Code
implementation.

## Technologies Used

- Microsoft Azure
- Azure Data Lake Storage Gen2
- Azure Databricks
- Unity Catalog
- Delta Lake
- Apache Spark
- Spark SQL
- Lakeflow Declarative Pipelines
- Lakeflow Jobs
- Databricks SQL Warehouse
- Mermaid
