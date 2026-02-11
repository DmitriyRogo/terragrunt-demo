variable "private_endpoints" {
  type = list(object({
    name                = string
    storage_account_key = string
    subnet_id           = string
    subresource_names   = list(string)
  }))
}

variable "storage_accounts" {
  type = map(object({
    id                    = string
    primary_blob_endpoint = string
  }))
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

resource "azurerm_private_endpoint" "this" {
  for_each = { for pe in var.private_endpoints : pe.name => pe }

  name                = each.value.name
  location            = var.location
  resource_group_name = var.resource_group_name
  subnet_id           = each.value.subnet_id

  private_service_connection {
    name                           = "${each.value.name}-connection"
    private_connection_resource_id = var.storage_accounts[each.value.storage_account_key].id
    subresource_names              = each.value.subresource_names
    is_manual_connection           = false
  }
}

output "private_endpoints" {
  value = { for k, pe in azurerm_private_endpoint.this : k => {
    id                 = pe.id
    private_ip_address = pe.private_service_connection[0].private_ip_address
  }}
}
