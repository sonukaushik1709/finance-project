module "rg" {
  source = "../../modules/azurerm_resource_group"
  rgs    = var.rgs

}
module "vnet" {
  depends_on = [module.rg]

  source = "../../modules/azurerm_virtual_network"
  vnets  = var.vnets
}

module "subnet" {
  depends_on = [module.vnet]
  source     = "../../modules/azurerm_subnet"
  subnets    = var.subnets
}

module "nsg"{
  depends_on = [module.rg,module.subnet]

  source = "../../modules/azurerm_network_security_group"
  nsgs = var.nsgs
}


module "association" {
  depends_on = [module.rg,module.subnet,module.nsg]
  source       = "../../modules/azurerm_subnet_network_security_group_association"
   subnet_ids    = module.subnet.subnet_ids 
  nsg_ids       = module.nsg.nsg_ids        
  associations  = var.associations 

 
}
