# Talos VM Module (Proxmox)

This Terraform module creates one or more **Talos OS virtual machines** on a Proxmox Virtual Environment (PVE) cluster.  
It is designed for quickly spinning up **Kubernetes control-plane and worker nodes** without repeating boilerplate VM code.

The module supports:
- Multiple VM creation using a **map of nodes**
- Custom CPU, RAM, disks per node
- Custom MAC addresses
- Booting Talos from ISO
- Optional tagging & metadata
- Reusable across clusters/environments

---

## 🚀 Features

- Creates VMs using the `proxmox_virtual_environment_vm` resource
- Supports **OS disk** + **data/Longhorn disk**
- Attaches Talos ISO automatically
- Allows VM customization using per-node definitions
- Simple reusable module for any Talos homelab or cluster

---

## 📁 Module Structure
``` file tree
modules/
└── talos-vm/
├── main.tf
├── variables.tf
├── outputs.tf
└── README.md  <– this file
```
---

## 📦 Inputs

| Name | Type | Required | Description |
|------|------|----------|-------------|
| `talos_nodes` | map(object) | Yes | Map of VM definitions to create |
| `node_name` | string | Yes | Proxmox node to host the VMs |
| `datastore_id` | string | No | Datastore for VM disks (default: `local-zfs`) |
| `iso_file_id` | string | No | ISO file to boot Talos (default: `local:iso/metal-amd64.iso`) |
| `bridge` | string | No | Network bridge to use (default: `vmbr0`) |
| `started` | bool | No | Whether to start the VM (default: `true`) |
| `on_boot` | bool | No | Start VM automatically on PVE boot (default: `true`) |
| `default_tags` | list(string) | No | Additional VM tags (default: `["talos","k8s"]`) |

### `talos_nodes` variable format

Each entry in the map must contain:

```hcl
talos_nodes = {
  "vm-name" = {
    vm_id        = number
    role         = string
    cpu_cores    = number
    cpu_sockets  = number
    memory_mb    = number
    os_disk_gb   = number
    data_disk_gb = number
    mac          = string
    description  = optional(string)
  }
}
```

Example Usage

```hcl
module "talos_vms" {
  source = "../../modules/talos-vm"

  node_name    = "pmxhost01"
  datastore_id = "local-zfs"
  iso_file_id  = "local:iso/metal-amd64.iso"
  bridge       = "vmbr0"

  talos_nodes = {
    "talos-cp-01" = {
      vm_id        = 600
      role         = "controlplane"
      cpu_cores    = 4
      cpu_sockets  = 1
      memory_mb    = 8192
      os_disk_gb   = 40
      data_disk_gb = 100
      mac          = "DE:AD:BE:EF:00:01"
    }

    "talos-w-01" = {
      vm_id        = 601
      role         = "worker"
      cpu_cores    = 4
      cpu_sockets  = 1
      memory_mb    = 8192
      os_disk_gb   = 40
      data_disk_gb = 200
      mac          = "DE:AD:BE:EF:00:02"
    }
  }
}
```

### Outputs

|**Output**|**Description**|
|---|---|
|vm_ids|Map of VM names to VM IDs|
|vm_names|List of VM names created|
|vms|Full VM objects|

