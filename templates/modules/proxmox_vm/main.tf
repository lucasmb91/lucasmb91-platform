resource "proxmox_virtual_environment_vm" "this" {
  name      = var.vm_general.name
  node_name = var.vm_general.node_name

  agent {
    enabled = var.vm_general.agent_enabled
  }

  cpu {
    cores = var.vm_sizing.cpu_cores
  }

  memory {
    dedicated = var.vm_sizing.memory
  }

  disk {
    datastore_id = var.vm_disk.datastore_id
    file_id      = var.vm_disk.file_id
    interface    = var.vm_disk.interface
    size         = var.vm_disk.size
  }

  network_device {
    bridge = var.vm_sizing.network_bridge
  }

  operating_system {
    type = var.vm_general.os_type
  }

  initialization {
    ip_config {
      ipv4 {
        address = var.vm_sizing.ipv4_address
      }
    }
  }
}
