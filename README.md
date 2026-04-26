# terraform-proxmox-vm-module

Terraform-модуль для создания одной виртуальной машины в Proxmox с использованием провайдера `bpg/proxmox`.

## Возможности

- Создает VM (`proxmox_virtual_environment_vm`)
- Настраивает CPU, память, диск, сеть и порядок старта
- Поддерживает cloud-init инициализацию:
  - IPv4-адрес
  - пользователя
  - SSH-ключ

## Требования

- Terraform `>= 1.3` (рекомендуется актуальная версия)
- Доступ к Proxmox API
- Провайдер `bpg/proxmox`

## Использование

```hcl
module "vm" {
  source = "./terraform-proxmox-vm-module"

  image_id       = "local:iso/ubuntu-24.04-cloudimg-amd64.img"
  ssh_public_key = file("~/.ssh/id_ed25519.pub")
  vm_password    = var.vm_password

  config = {
    vm_id                       = 101
    name                        = "vm-ubuntu-01"
    node_name                   = "pve"
    description                 = "Ubuntu VM from module"
    tags                        = ["terraform", "ubuntu"]
    on_boot                     = true
    startup_order               = "3"
    startup_up_delay            = "30"
    startup_down_delay          = "30"
    agent_enabled               = true
    cpu_cores                   = 2
    cpu_type                    = "x86-64-v2-AES"
    memory_dedicated            = 2048
    memory_floating             = 0
    disk_datastore_id           = "local-lvm"
    disk_interface              = "virtio0"
    initialization_datastore_id = "local-lvm"
    ipv4_address                = "192.168.1.101/24"
    username                    = "ubuntu"
    bridge                      = "vmbr0"
  }
}
```

## Входные переменные

- `image_id` (`string`) — ID загруженного образа в datastore Proxmox
- `ssh_public_key` (`string`) — содержимое публичного SSH-ключа
- `vm_password` (`string`, sensitive) — пароль пользователя ВМ
- `config` (`object`) — конфигурация VM:
  - `vm_id` (`number`)
  - `name` (`string`)
  - `node_name` (`string`)
  - `description` (`string`)
  - `tags` (`list(string)`)
  - `on_boot` (`bool`)
  - `startup_order` (`string`)
  - `startup_up_delay` (`string`)
  - `startup_down_delay` (`string`)
  - `agent_enabled` (`bool`)
  - `cpu_cores` (`number`)
  - `cpu_type` (`string`)
  - `memory_dedicated` (`number`)
  - `memory_floating` (`number`)
  - `disk_datastore_id` (`string`)
  - `disk_interface` (`string`)
  - `initialization_datastore_id` (`string`)
  - `ipv4_address` (`string`)
  - `username` (`string`)
  - `bridge` (`string`)

## Выходные значения

- `id` — ID ресурса VM в Proxmox
- `name` — имя VM
