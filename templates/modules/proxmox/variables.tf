variable "vm_general" {
  description = "Configurações gerais da VM"
  type = object({
    name          = string
    node_name     = string
    agent_enabled = optional(bool, true)
    os_type       = optional(string, "l26")
  })
}

variable "vm_sizing" {
  description = "Configurações de dimensionamento e rede da VM"
  type = object({
    cpu_cores      = optional(number, 2)
    memory         = optional(number, 2048)
    network_bridge = optional(string, "vmbr0")
    ipv4_address   = optional(string, "dhcp")
  })
}

variable "vm_disk" {
  description = "Configurações do disco primário da VM"
  type = object({
    datastore_id = optional(string, "local-lvm")
    file_id      = string
    interface    = optional(string, "scsi0")
    size         = optional(number, 20)
  })
}

variable "additional_disks" {
  description = "Discos adicionais para a VM"
  type = map(object({
    datastore_id = optional(string, "local-lvm")
    interface    = string
    size         = number
    file_format  = optional(string, "raw")
  }))
  default = {}
}
