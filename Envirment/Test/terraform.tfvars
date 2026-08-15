RGS = {
  RGS1 = {
    name     = "RGTest"
    location = "centralindia"
  }
  RGS2 = {
    name     = "RGProd"
    location = "centralindia"
  }
  RGS3 = {
    name     = "RGUAT"
    location = "centralindia"
  }
}

storage = {
  ST = {
    sname                    = "storage45680765"
    resource_group_name      = "RGTest"
    location                 = "centralindia"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    cname                    = "container1"
    container_access_type    = "blob"
    bname                    = "blob1"
    type                     = "Block"
  }

  ST1 = {
    sname                    = "storage450909856"
    resource_group_name      = "RGProd"
    location                 = "centralindia"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    cname                    = "container2"
    container_access_type    = "blob"
    bname                    = "blob2"
    type                     = "Block"
  }

  ST2 = {
    sname                    = "storage08670785"
    resource_group_name      = "RGUAT"
    location                 = "centralindia"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    cname                    = "container3"
    container_access_type    = "blob"
    bname                    = "blob3"
    type                     = "Block"
  }
}


vnets = {
  VNET1 = {
    name                = "TestVnet"
    location            = "centralindia"
    resource_group_name = "RGTest"
    address_space       = ["10.0.0.0/16"]
  }
  VNET2 = {
    name                = "ProdVnet"
    location            = "centralindia"
    resource_group_name = "RGProd"
    address_space       = ["10.0.0.0/16"]
  }
  VNET3 = {
    name                = "UATVnet"
    location            = "centralindia"
    resource_group_name = "RGUAT"
    address_space       = ["10.0.0.0/16"]
  }

}

subs = {
  snet1 = {
    sname               = "Public_Sub"
    resource_group_name = "RGTest"
    vnetname            = "TestVnet"
    addressPrefix       = ["10.0.1.0/24"]
  }
  snet2 = {
    sname               = "Public_private"
    resource_group_name = "RGTest"
    vnetname            = "TestVnet"
    addressPrefix       = ["10.0.2.0/24"]
  }

}

pipe = {
  pip1 = {
    pname                  = "publicip"
    pipresource_group_name = "RGTest"
    pipallocation_method   = "Static"
    piplocation            = "centralindia"
  }

  pip2 = {
    pname                  = "publicip1"
    pipresource_group_name = "RGTest"
    pipallocation_method   = "Static"
    piplocation            = "centralindia"
  }
}


vms = {

  vm1 = {
    nic_name            = "testnic1"
    nsgname             = "TestNSG"
    name                = "TestVM1"
    location            = "centralindia"
    resource_group_name = "RGTest"
    # network_interface_ids = azurerm_resource_group.nic1[each.key].id
    vm_size                = "Standard_D2s_v3"
    dataname               = "datablock1"
    ipconfigname           = "internal"
    sname                  = "Public_Sub"
    vnet                   = "TestVnet"
    pname                  = "publicip"
    pipresource_group_name = "RGTest"
    pipallocation_method   = "Static"
    piplocation            = "centralindia"


  }

  vm2 = {
    resource_group_name    = "RGTest"
    nsgname                = "TestNSG"
    nic_name               = "testnic2"
    location               = "centralindia"
    dataname               = "datablock2"
    ipconfigname           = "internal"
    sname                  = "Public_private"
    vnet                   = "TestVnet"
    name                   = "TestVM2"
    vm_size                = "Standard_D2s_v3"
    pname                  = "publicip1"
    pipresource_group_name = "RGTest"
    pipallocation_method   = "Static"
    piplocation            = "centralindia"

  }
}

