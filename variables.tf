variable "image_id" {
  description = "ID of downloaded image in Proxmox datastore"
  type        = string
}

variable "ssh_public_key" {
  description = "SSH public key contents for VM user"
  type        = string
}

variable "vm_password" {
  description = "Password for VM user account"
  type        = string
  sensitive   = true
}

variable "config" {
  description = "Single VM configuration"
  type = object({
    vm_id                       = number
    name                        = string
    node_name                   = string
    description                 = string
    tags                        = list(string)
    on_boot                     = bool
    startup_order               = string
    startup_up_delay            = string
    startup_down_delay          = string
    agent_enabled               = bool
    cpu_cores                   = number
    cpu_type                    = string
    memory_dedicated            = number
    memory_floating             = number
    disk_datastore_id           = string
    disk_interface              = string
    disk_size                   = optional(number)
    initialization_datastore_id = string
    ipv4_address                = string
    username                    = string
    bridge                      = string
  })
}
