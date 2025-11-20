resource "azurerm_subnet_network_security_group_association" "association" {
  for_each = var.associations

  subnet_id                 = var.subnet_ids[each.value.subnet_id]
  network_security_group_id = var.nsg_ids[each.value.nsg_id]
}

variable "subnet_ids" {
  type = map(string)
}

variable "nsg_ids" {
  type = map(string)
}

variable "associations" {
  type = map(object({
    subnet_id = string
    nsg_id    = string
  }))
}
