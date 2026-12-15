variable "name" {
  type        = string
  description = "Workload and environment, e.g. nextops-dev"
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "vnet_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "subnet_cidrs" {
  type        = map(string)
  description = "Subnet name prefix to CIDR"
}

variable "nsg_rules" {
  type = map(object({
    subnet   = string
    priority = number
    access   = string
    ports    = list(string)
    source   = string
  }))

  validation {
    condition     = alltrue([for r in values(var.nsg_rules) : contains(["Allow", "Deny"], r.access)])
    error_message = "access must be Allow or Deny."
  }
}

variable "tags" {
  type    = map(string)
  default = {}
}