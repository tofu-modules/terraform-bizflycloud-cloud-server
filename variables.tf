variable "create" {
  description = "(Optional) Determines whether resources will be created (affects all resources). Default is TRUE."
  type        = bool
  default     = true
}

variable "name" {
  type        = string
  description = "(Required) The name of server instance."
}

variable "ssh_key" {
  type        = string
  description = "(Required) The SSH key name."
}

variable "availability_zone" {
  type        = string
  description = "(Optional) The availability zone of server instance."
  default     = "HN1"
}

variable "instance_type" {
  type    = string
  default = "4c_8g"
}

variable "instance_category" {
  type    = string
  default = "premium"
}

variable "root_disk_type" {
  type    = string
  default = "SSD" # HDD
}

variable "root_disk_size" {
  type    = number
  default = 160 # GB
}

variable "network_plan" {
  type    = string
  default = "free_bandwidth" # free_datatransfer
}

variable "billing_plan" {
  type    = string
  default = "saving_plan" # on_demand
}

variable "state" {
  type    = string
  default = "running" # stopped
}

variable "public_ipv4" {
  type = object({
    enabled      = bool
    firewall_ids = list(string)
  })
  default = {
    enabled      = true
    firewall_ids = []
  }
}

variable "public_ipv6" {
  type = object({
    enabled      = bool
    firewall_ids = list(string)
  })
  default = {
    enabled      = true
    firewall_ids = []
  }
}

variable "network_interfaces" {
  type = map(object({
    network_id   = string
    name         = optional(string)
    firewall_ids = optional(list(string), [])
    ip_address   = optional(string)
  }))
  description = "(Optional) The network interface config."
  default     = {}
}
