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