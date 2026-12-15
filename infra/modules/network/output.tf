output "vnet_id" {
  value = azurerm_virtual_network.this.id
}

output "subnet_ids" {
  value = { for name, s in azurerm_subnet.this : name => s.id }
}