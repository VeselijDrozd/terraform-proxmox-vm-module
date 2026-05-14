output "id" {
  description = "Proxmox VM resource ID"
  value       = proxmox_virtual_environment_vm.this.id
}

output "name" {
  description = "VM name"
  value       = proxmox_virtual_environment_vm.this.name
}

output "ipv4_addresses" {
  description = "IPv4 addresses from QEMU guest agent (list per NIC; each NIC is a list of strings)"
  value       = proxmox_virtual_environment_vm.this.ipv4_addresses
}
