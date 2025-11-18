// modules/talos-vm/main.tf

resource "proxmox_virtual_environment_vm" "this" {
  for_each = var.talos_nodes

  # -----------------------
  # Identity
  # -----------------------
  name      = each.key
  node_name = var.node_name
  vm_id     = each.value.vm_id

  # Include IP in description for easy visibility in Proxmox UI
  description = coalesce(
    try(each.value.description, null),
    "Talos ${each.value.role} node - IP: ${each.value.ip}"
  )

  # Default tags + role tag
  tags = concat(
    var.default_tags,
    compact([each.value.role])
  )

  started = var.started
  on_boot = var.on_boot

  agent {
    # Talos doesn't use qemu guest agent
    enabled = false
  }

  # -----------------------
  # Boot (ISO -> Disk)
  # -----------------------
  boot_order = ["ide2", "scsi0"]

  # -----------------------
  # CPU / Memory
  # -----------------------
  cpu {
    cores   = each.value.cpu_cores
    sockets = each.value.cpu_sockets
    type    = "host"
  }

  memory {
    dedicated = each.value.memory_mb
  }

  # -----------------------
  # OS Disk
  # -----------------------
  disk {
    interface    = "scsi0"
    datastore_id = var.datastore_id
    size         = each.value.os_disk_gb
    file_format  = "raw"
    cache        = "none"
    discard      = "ignore"
    ssd          = false
  }

  # -----------------------
  # Data / Longhorn Disk
  # -----------------------
  disk {
    interface    = "scsi1"
    datastore_id = var.datastore_id
    size         = each.value.data_disk_gb
    file_format  = "raw"
    cache        = "none"
    discard      = "ignore"
    ssd          = false
  }

  # -----------------------
  # Talos ISO
  # -----------------------
  cdrom {
    interface = "ide2"
    file_id   = var.iso_file_id
  }

  # -----------------------
  # Network
  # -----------------------
  # NOTE:
  # - Proxmox does NOT set IP here.
  # - We only set the MAC address so Talos can reliably attach
  #   the static IP configured in the Talos machine config.
  network_device {
    bridge      = var.bridge
    model       = "virtio"
    mac_address = each.value.mac
  }
}