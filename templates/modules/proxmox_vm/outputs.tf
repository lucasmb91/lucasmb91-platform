output "vm_id" {
  description = "The ID of the virtual machine"
  value       = proxmox_virtual_environment_vm.this.id
}

output "vm_name" {
  description = "The name of the virtual machine"
  value       = proxmox_virtual_environment_vm.this.name
}

output "ipv4_addresses" {
  description = "The IPv4 addresses of the virtual machine"
  value       = proxmox_virtual_environment_vm.this.ipv4_addresses
}
