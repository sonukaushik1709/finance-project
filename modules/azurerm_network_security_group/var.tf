variable "nsgs" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string

    security_rules = optional(map(object({

      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string

      # updated to match main.tf
      source_address_prefixes      = list(string)
      destination_address_prefixes = list(string)

    })))
  }))
}
