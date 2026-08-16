# Approach 2: Environment-Centric Azure Resource Group

Complete Terraform example for creating an Azure Resource Group in DEV, QA, and PROD using the **Environment-Centric Architecture**.

## Architecture

- `modules/resource_group` contains reusable Resource Group creation logic.
- `environments/dev`, `environments/qa`, and `environments/prod` are independent Terraform roots.
- Each environment calls `modules/resource_group` directly from its `main.tf`.
- There is no environment-level `resource_group/` child folder.
- Each environment keeps one `terraform.tfvars` and one remote state key.

## Included workflows

- `.github/workflows/terraform-resource-group.yml`
  - Self-hosted runner
  - GitHub OIDC authentication
  - Format, init, validate, plan, and controlled apply
- `.github/workflows/terraform-quality.yml`
  - Terraform format
  - TFLint
  - Checkov
  - Trivy IaC scan

## Required GitHub environment variables

Configure these variables for DEV, QA, and PROD GitHub environments:

- `AZURE_CLIENT_ID`
- `AZURE_TENANT_ID`
- `AZURE_SUBSCRIPTION_ID`
- `TFSTATE_RESOURCE_GROUP`
- `TFSTATE_STORAGE_ACCOUNT`
- `TFSTATE_CONTAINER`

## Local execution

```bash
cd environments/dev
cp backend.hcl.example backend.hcl
# Replace backend placeholders before initialization.
terraform init -backend-config=backend.hcl
terraform fmt -check -recursive
terraform validate
terraform plan
terraform apply
```

## Important safety note

Deleting an Azure Resource Group can delete the resources contained within it. The provider feature in this example prevents Resource Group deletion while resources remain inside the group.
