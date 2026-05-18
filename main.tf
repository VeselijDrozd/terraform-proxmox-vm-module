terraform {
  required_providers {
    proxmox = {
      source = "bpg/proxmox"
    }
  }
}

resource "proxmox_virtual_environment_vm" "this" {
  name        = var.config.name
  description = var.config.description
  tags        = var.config.tags

  node_name = var.config.node_name
  vm_id     = var.config.vm_id
  on_boot   = var.config.on_boot

  agent {
    enabled = var.config.agent_enabled
  }

  startup {
    order      = var.config.startup_order
    up_delay   = var.config.startup_up_delay
    down_delay = var.config.startup_down_delay
  }

  cpu {
    cores = var.config.cpu_cores
    type  = var.config.cpu_type
  }

  memory {
    dedicated = var.config.memory_dedicated
    floating  = var.config.memory_floating
  }

  disk {
    datastore_id = var.config.disk_datastore_id
    import_from  = var.image_id
    interface    = var.config.disk_interface
    size         = var.config.disk_size
  }

  initialization {
    datastore_id = var.config.initialization_datastore_id

    ip_config {
      ipv4 {
        address = var.config.ipv4_address
      }
    }

    user_account {
      keys     = [var.ssh_public_key]
      password = var.vm_password
      username = var.config.username
    }
  }

  network_device {
    bridge = var.config.bridge
  }
}
