resource "azurerm_resource_group" "rg" {
for_each = var.envs
name = "${each.key}-rg"
location = each.value
   
   tags = {
    environment = each.key
}
}

resource "azurerm_storage_account" "rg_stg" {
  for_each = var.envs
  name = "${each.key}ssttgg"
  resource_group_name = azurerm_resource_group.rg[each.key].name
  location = azurerm_resource_group.rg[each.key].location
  account_tier = "Standard"
  account_replication_type = "LRS"
   tags = {
    environment = each.key

 
}
}