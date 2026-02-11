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
      name = "demouatsa${get_env("USER", "demo")}"
    },
    { 
      name           = "demouatsa2${get_env("USER", "demo")}"
      is_hns_enabled = true
      sftp_enabled   = true
      access_tier    = "Cool"
    }
  ]
  resource_group_name = dependency.rg.outputs.resource_groups["demo-uat-rg"].name
  location            = dependency.rg.outputs.resource_groups["demo-uat-rg"].location
}
