variable "resource_groups" {
  type = list(object({
    name     = string
    location = string
  }))
}

resource "azurerm_resource_group" "this" {
  for_each = { for rg in var.resource_groups : rg.name => rg }

  name     = each.value.name
  location = each.value.location
}

output "resource_groups" {
  value = { for k, rg in azurerm_resource_group.this : k => {
    name     = rg.name
    location = rg.location
  }}
}
