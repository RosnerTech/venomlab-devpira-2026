output "vm_name" {
  description = "Nome da VM."
  value       = proxmox_virtual_environment_vm.venomlab.name
}
output "vm_id" {
  description = "ID Proxmox da VM."
  value       = proxmox_virtual_environment_vm.venomlab.vm_id
}
output "ipv4_addresses" {
  description = "IPv4 reportados pelo QEMU Guest Agent."
  value       = proxmox_virtual_environment_vm.venomlab.ipv4_addresses
}
