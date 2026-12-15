locals {
  name = "${var.project}-${var.environment}"

  tags = {
    project     = var.project
    environment = var.environment
    managed_by  = "terraform"
  }

  subnet_cidrs = {
    frontend = "10.0.1.0/24"
  }

  nsg_rules = {
    "allow-ssh-admin" = { subnet = "frontend", priority = 100, access = "Allow", ports = ["22"], source = var.admin_ip }
    "allow-http"      = { subnet = "frontend", priority = 110, access = "Allow", ports = ["80"], source = "Internet" }
  }
}

resource "azurerm_resource_group" "main" {
  name     = "rg-${local.name}-${var.region_short}"
  location = var.location
  tags     = local.tags
}

module "network" {
  source = "../../modules/network"

  name                = local.name
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  subnet_cidrs        = local.subnet_cidrs
  nsg_rules           = local.nsg_rules
  tags                = local.tags
}

module "vm" {
  source = "../../modules/vm"

  name                = local.name
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  subnet_id           = module.network.subnet_ids["frontend"]
  vm_size             = var.vm_size
  ssh_public_key      = var.ssh_public_key
  tags                = local.tags
}