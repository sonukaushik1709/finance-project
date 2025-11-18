rgs = {
  rg1 = {

    name     = "flipcart"
    location = "centralindia"

  }
}

vnets = {
  vnet1 = {

    name                = "flipcart-vnet"
    resource_group_name = "flipcart"
    location            = "centralindia"
    address_space       = ["10.0.0.0/16"]
  }
}


subnets = {
  subnet1 = {
    name                 = "frontend-subnet"
    resource_group_name  = "flipcart"
    virtual_network_name = "flipcart-vnet"
    address_prefixes     = ["]10.0.1.0/24"]

  }
  subnet2 = {
    name                 = "backend-subnet"
    resource_group_name  = "flipcart"
    virtual_network_name = "flipcart-vnet"
    address_prefixes     = ["10.0.2.0/24"]

  }
}