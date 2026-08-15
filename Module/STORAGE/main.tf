resource "azurerm_storage_account" "StorageB" {

  for_each                 = var.Storage
  name                     = each.value.sname
  resource_group_name      = each.value.resource_group_name
  location                 = each.value.location
  account_tier             = each.value.account_tier
  account_replication_type = each.value.account_replication_type
}

resource "azurerm_storage_container" "STContainerB" {
  
  depends_on = [ azurerm_storage_account.StorageB ]
  for_each                 = var.Storage
  # for_each = var.STContainer
  name                  = each.value.cname
  storage_account_id    = azurerm_storage_account.StorageB[each.key].id
  container_access_type = each.value.container_access_type
  

}

resource "azurerm_storage_blob" "BLOBB" {
  
  depends_on = [ azurerm_storage_container.STContainerB ]
  # for_each=var.blob
  for_each                 = var.Storage
  name                 = each.value.bname
  storage_container_id = azurerm_storage_container.STContainerB[each.key].id
  type                 = each.value.type
  source = "sample.txt"
  
}
