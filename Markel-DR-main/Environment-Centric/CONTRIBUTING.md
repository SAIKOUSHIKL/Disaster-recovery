# Contributing

- Create a feature branch.
- Keep variable names consistent between environment and module layers.
- Run `terraform fmt -recursive` before committing.
- Validate each changed environment root.
- Review the complete Terraform plan.
- Never commit credentials, `backend.hcl`, state files, or plan files.
