// modules/talos-vm/outputs.tf

output "vm_ids" {
  description = "Map of VM names to Proxmox VM IDs"
  value = {
    for name, vm in proxmox_virtual_environment_vm.this :
    name => vm.vm_id
  }
}

output "vm_names" {
  description = "List of VM names created by this module"
  value       = [for name, _ in proxmox_virtual_environment_vm.this : name]
}

output "vms" {
  description = "Full VM objects for further references (depends_on, etc.)"
  value       = proxmox_virtual_environment_vm.this
}

output "node_ips" {
  description = "Map of VM names to their Talos IPs (from input talos_nodes)"
  value = {
    for name, cfg in var.talos_nodes :
    name => cfg.ip
  }
}

output "node_mac_addresses" {
  description = "Map of VM names to their MAC addresses (from input talos_nodes)"
  value = {
    for name, cfg in var.talos_nodes :
    name => cfg.mac
  }
}