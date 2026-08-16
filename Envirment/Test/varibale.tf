variable "RGS" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "storage" {
  type = map(object({
    sname                    = string
    resource_group_name      = string
    location                 = string
    account_tier             = string
    account_replication_type = string
    cname                    = string
    container_access_type    = string
    bname                    = string
    type                     = string
  }))
}

variable "vnets" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))
}

variable "subs" {
  type = map(object({
    sname               = string
    resource_group_name = string
    vnetname            = string
    addressPrefix       = list(string)
  }))
}

variable "pipe" {
  type = map(object({
    pname                  = string
    pipresource_group_name = string
    pipallocation_method   = string
    piplocation            = string
  }))
}

variable "vms" {
  type = map(object({
    nic_name               = string
    nsgname                = string
    name                   = string
    location               = string
    resource_group_name    = string
    vm_size                = string
    dataname               = string
    ipconfigname           = string
    sname                  = string
    vnet                   = string
    pname                  = string
    pipresource_group_name = string
    pipallocation_method   = string
    piplocation            = string
  }))
}