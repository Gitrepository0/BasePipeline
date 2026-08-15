module "rg" {

  source = "../../Module/RG"
  RG     = var.RGS

}

module "storage" {

  depends_on = [module.rg]

  source  = "../../Module/STORAGE"
  Storage = var.storage

}

module "vnet" {

  depends_on = [module.rg]

  source = "../../Module/VNET"
  VNET   = var.vnets
}

module "pipe" {

  depends_on = [module.rg]
  source     = "../../Module/PIP"
  pip        = var.pipe
}

module "vm" {
  depends_on = [module.subs]
  source     = "../../Module/VM"
  vm         = var.vms
}

module "subs" {

  depends_on = [module.vnet]

  source = "../../Module/Subnet"
  sub    = var.subs

}