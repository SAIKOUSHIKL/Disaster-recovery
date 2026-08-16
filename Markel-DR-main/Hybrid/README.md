# DRP Azure Resource Group Terraform

A complete example of the **Hybrid Environment-Service Module Architecture** for creating one Azure Resource Group in DEV, QA, and PROD.

## Repository behavior

- `modules/resource_group` contains the reusable Azure Resource Group implementation.
- `environments/<env>` is the Terraform root and owns backend, provider, versions, variables, tfvars, outputs, and state.
- `environments/<env>/resource_group` is a child service module.
- Run Terraform from the environment root, not from the service child folder.
- Each environment has one `terraform.tfvars` file.

## Before running

1. Create the Azure Storage backend separately.
2. Copy `backend.hcl.example` to `backend.hcl` in the target environment and replace placeholders.
3. Authenticate to Azure using Azure CLI locally, or GitHub OIDC in CI/CD.

## Local commands

```bash
cd environments/dev
cp backend.hcl.example backend.hcl
terraform init -backend-config=backend.hcl
terraform fmt -check -recursive
terraform validate
terraform plan
terraform apply
```

## Important

Deleting an Azure Resource Group deletes resources contained in the group. The provider configuration enables the AzureRM protection that blocks deletion when the Resource Group still contains resources.
