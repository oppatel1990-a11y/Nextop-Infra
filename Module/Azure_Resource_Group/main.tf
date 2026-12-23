resource "azurerm_resource_group" "rg" {
  for_each = var.resource_group
  name     = each.value.name
  location = each.value.location
}

output "resource_group_ids" {
  value = { for key, rg in azurerm_resource_group.rg : key => rg.id }
}