resource_group_name = "rg-drp-qa"
location            = "Central US"
managed_by          = null

tags = {
  environment = "qa"
  application = "drp"
  owner       = "devops-qa"
  criticality = "pre-production"
  managed_by  = "terraform"
}
