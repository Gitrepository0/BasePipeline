resource "azurerm_subnet" "subnet1" {

  for_each             = var.sub
  name                 = each.value.sname
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.vnetname
  address_prefixes     = each.value.addressPrefix
}