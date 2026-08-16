# Contributing

- Create a feature branch.
- Run `terraform fmt -recursive`.
- Run `terraform validate` from each changed environment root.
- Review the full Terraform plan before merge.
- Do not commit credentials, `backend.hcl`, Terraform state, or plan files.
