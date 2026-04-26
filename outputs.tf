output "id" {
  description = "Proxmox VM resource ID"
  value       = proxmox_virtual_environment_vm.this.id
}

output "name" {
  description = "VM name"
  value       = proxmox_virtual_environment_vm.this.name
}
