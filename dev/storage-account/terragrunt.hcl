include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "../../modules/storage-accounts"
}

dependency "rg" {
  config_path = "../resource-group"
}

inputs = {
  storage_accounts = [
    { 
      name           = "a-workload-01r01d"
      access_tier    = "Hot"
      is_hns_enabled = false
      sftp_enabled   = false
    },
    { 
      name           = "a-workload-02r01d"
      is_hns_enabled = true
      sftp_enabled   = true
      access_tier    = "Cool"
    }
  ]
  resource_group_name = dependency.rg.outputs.resource_groups["demo-dev-rg"].name
  location            = dependency.rg.outputs.resource_groups["demo-dev-rg"].location
}
