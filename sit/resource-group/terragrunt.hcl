include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "../../modules/resource-group"
}

inputs = {
  resource_groups = [
    {
      name     = "demo-sit-rg"
      location = "eastus"
    }
  ]
}
