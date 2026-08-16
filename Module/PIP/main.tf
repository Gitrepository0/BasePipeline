resource "azurerm_public_ip" "pip" {

  for_each            = var.pip
  name                = each.value.pname
  resource_group_name = each.value.pipresource_group_name
  allocation_method   = each.value.pipallocation_method
  location            = each.value.piplocation
}