include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "../../modules/resource-group"
}

inputs = {
  name     = "demo-uat-rg"
  location = "eastus"
}
