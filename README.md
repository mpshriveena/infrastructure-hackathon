# Infrastructure as Code - Terraform

This repository contains Terraform configurations for managing AWS infrastructure.

## Purpose

This repository is used by the **Audit Intelligence Agent** to detect Terraform drift. When CloudTrail detects a resource creation event, the agent:

1. Searches this repository via **GitHub MCP**
2. Looks for Terraform resource definitions matching the created resource
3. Determines if the resource was:
   - ✅ **Terraform-managed** (found in this repo) → No action needed
   - ❌ **Manually created** (NOT found) → Creates Jira ticket for remediation

## Repository Structure

```
terraform-infrastructure/
├── providers.tf           # AWS provider and backend configuration
├── variables.tf           # Input variables
├── s3.tf                  # S3 bucket resources
├── rds.tf                 # RDS database instances
├── security_groups.tf     # Security group definitions
└── README.md             # This file
```

## Managed Resources

### S3 Buckets
- `my-app-data-prod` - Production application data
- `my-app-data-staging` - Staging environment data

### RDS Databases
- `my-app-postgres-prod` - Production PostgreSQL 15.4
- `my-app-postgres-staging` - Staging PostgreSQL 15.4

### Security Groups
- `my-app-rds-sg` - Database access control
- `my-app-application-sg` - Application server access control

## Resources NOT Managed by Terraform

The following resources are intentionally **not** defined here (manual creations that should trigger alerts):

- ❌ VPC `vpc-manual-12345` - Created manually in console
- ❌ Lambda function `emergency-fix-function` - Created by Root user

If you create AWS resources manually without adding them to this repository, the Audit Intelligence Agent will detect them and create Jira tickets.

## Usage

### Initialize Terraform
```bash
terraform init
```

### Plan Changes
```bash
terraform plan
```

### Apply Changes
```bash
terraform apply
```

## GitHub MCP Integration

Once this repository is pushed to GitHub:

1. In Databricks, go to **Settings → Connectors → GitHub**
2. Click **Connect** and authorize access to this repository
3. The agent can now search Terraform code with `search_code()` and `get_file_contents()`

## Tags

All resources managed by Terraform have these tags:
- `ManagedBy = "Terraform"`
- `Environment = "prod" | "staging"`
- `Owner = "<team-email>"`

## Questions?

Contact the Platform Team: platform-team@company.com