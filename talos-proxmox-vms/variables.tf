// modules/talos-vm/variables.tf

variable "node_name" {
  description = "Proxmox node where VMs will be created (e.g., pmxhost01)"
  type        = string
}

variable "datastore_id" {
  description = "Proxmox datastore ID for VM disks"
  type        = string
  default     = "local-zfs"
}

variable "iso_file_id" {
  description = "Proxmox ISO file ID for the Talos metal ISO"
  type        = string
  default     = "local:iso/metal-amd64.iso"
}

variable "bridge" {
  description = "Proxmox bridge for VM network (e.g., vmbr0)"
  type        = string
  default     = "vmbr0"
}

variable "started" {
  description = "Whether the VM should be started"
  type        = bool
  default     = true
}

variable "on_boot" {
  description = "Whether the VM should start automatically when the Proxmox node boots"
  type        = bool
  default     = true
}

variable "default_tags" {
  description = "Default tags to apply to all Talos VMs"
  type        = list(string)
  default     = ["talos", "k8s"]
}

variable "talos_nodes" {
  description = <<-EOT
    Map of Talos nodes to create.

    IMPORTANT:
    - 'mac' must be a static MAC so Talos can reliably attach the configured IP.
    - 'ip' is not used by Proxmox directly. It is passed so:
        * Talos machine configs (talhelper, etc.) can assign static IPs.
        * Documentation and outputs can reference node IPs.
  EOT

  type = map(object({
    vm_id        = number
    role         = string
    cpu_cores    = number
    cpu_sockets  = number
    memory_mb    = number
    os_disk_gb   = number
    data_disk_gb = number
    mac          = string
    ip           = string
    description  = optional(string)
  }))
}