variable "storage_accounts" {
  type = list(object({
    name            = string
    is_hns_enabled  = optional(bool, false)
    sftp_enabled    = optional(bool, false)
    access_tier     = optional(string, "Hot")
  }))
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

resource "azurerm_storage_account" "this" {
  for_each = { for sa in var.storage_accounts : sa.name => sa }

  name                     = each.value.name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  is_hns_enabled           = each.value.is_hns_enabled
  sftp_enabled             = each.value.sftp_enabled
  access_tier              = each.value.access_tier
}

output "storage_accounts" {
  value = { for k, sa in azurerm_storage_account.this : k => {
    id                     = sa.id
    primary_blob_endpoint  = sa.primary_blob_endpoint
  }}
}
