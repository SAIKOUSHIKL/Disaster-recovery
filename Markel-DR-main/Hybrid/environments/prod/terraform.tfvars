resource_group_name = "rg-drp-prod"
location            = "Central US"
managed_by          = null

tags = {
  environment = "prod"
  application = "drp"
  owner       = "devops-prod"
  criticality = "production"
  managed_by  = "terraform"
}
