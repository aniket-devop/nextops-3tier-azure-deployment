variable "project" {
  type    = string
  default = "nextops"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "location" {
  type    = string
  default = "centralindia"
}

variable "region_short" {
  type    = string
  default = "cin"
}

variable "vm_size" {
  type = string
}

variable "ssh_public_key" {
  type = string
}

variable "admin_ip" {
  type        = string
  description = "Public IP allowed to SSH, CIDR form (x.x.x.x/32)"

  validation {
    condition     = can(cidrnetmask(var.admin_ip))
    error_message = "admin_ip must be a valid CIDR, e.g. 1.2.3.4/32."
  }
}