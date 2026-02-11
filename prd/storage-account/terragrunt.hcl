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
      name = "demoprdsa${get_env("USER", "demo")}"
    },
    { 
      name           = "demoprdsa2${get_env("USER", "demo")}"
      is_hns_enabled = true
      sftp_enabled   = true
      access_tier    = "Cool"
    }
  ]
  resource_group_name = dependency.rg.outputs.name
  location            = dependency.rg.outputs.location
}
