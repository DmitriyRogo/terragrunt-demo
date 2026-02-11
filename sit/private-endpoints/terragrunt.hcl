include "root" {
  path = find_in_parent_folders()
}

terraform {
  source = "../../modules/private-endpoints"
}

dependency "rg" {
  config_path = "../resource-group"
}

dependency "storage" {
  config_path = "../storage-account"
}

inputs = {
  private_endpoints = [
    {
      name                           = "pe-sa1-blob"
      storage_account_key            = "demositsa${get_env("USER", "demo")}"
      subnet_id                      = "/subscriptions/<subscription-id>/resourceGroups/<rg>/providers/Microsoft.Network/virtualNetworks/<vnet>/subnets/<subnet>"
      subresource_names              = ["blob"]
    },
    {
      name                           = "pe-sa2-blob-file"
      storage_account_key            = "demositsa2${get_env("USER", "demo")}"
      subnet_id                      = "/subscriptions/<subscription-id>/resourceGroups/<rg>/providers/Microsoft.Network/virtualNetworks/<vnet>/subnets/<subnet>"
      subresource_names              = ["blob", "file"]
    }
  ]
  storage_accounts    = dependency.storage.outputs.storage_accounts
  resource_group_name = dependency.rg.outputs.resource_groups["demo-sit-rg"].name
  location            = dependency.rg.outputs.resource_groups["demo-sit-rg"].location
}
