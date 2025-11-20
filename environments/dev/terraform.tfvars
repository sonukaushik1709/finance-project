rgs = {
  rg1 = {

    name     = "flipcart"
    location = "centralindia"

  }
   rg2 = {

    name     = "flipcart1"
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
    address_prefixes     = ["10.0.1.0/24"]

  }
  subnet2 = {
    name                 = "backend-subnet"
    resource_group_name  = "flipcart"
    virtual_network_name = "flipcart-vnet"
    address_prefixes     = ["10.0.2.0/24"]

  }
}

nsgs = {
  nsg1 = {
    name                = "frontend-nsg"
    location            = "centralindia"
    resource_group_name = "flipcart"
    security_rules = {   
      rules1 = {
        name                         = "test123"
        priority                     = 100
        direction                    = "Inbound"
        access                       = "Allow"
        protocol                     = "Tcp"
        source_port_range            = "*"
        destination_port_range       = "*"
        source_address_prefixes      = ["0.0.0.0/0"]    
        destination_address_prefixes = ["0.0.0.0/0"]     
      }
    }
  }

  nsg2 = {
    name                = "backend-nsg"
    location            = "centralindia"
    resource_group_name = "flipcart"
    security_rules = {  
      rules2 = {
        name                         = "test1234"
        priority                     = 200
        direction                    = "Outbound"
        access                       = "Allow"
        protocol                     = "Tcp"
        source_port_range            = "*"
        destination_port_range       = "*"
        source_address_prefixes      = ["0.0.0.0/0"]     
        destination_address_prefixes = ["0.0.0.0/0"]      
      }
    }
  }
}

associations = {
  association1 = {
    subnet_id = "subnet1"
    nsg_id    = "nsg1"
  }
  association2 = {
    subnet_id = "subnet2"
    nsg_id    = "nsg2"
  }
}