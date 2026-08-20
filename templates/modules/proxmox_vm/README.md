# Proxmox VM Terraform Module

Este é um módulo básico do Terraform para criar Máquinas Virtuais no Proxmox, utilizando o provider `bpg/proxmox`.

## Exemplo de uso

```hcl
module "proxmox_vm" {
  source = "./templates/modules/proxmox"

  vm_general = {
    name      = "minha-vm"
    node_name = "pve-01"
  }

  vm_sizing = {
    cpu_cores      = 4
    memory         = 4096
    network_bridge = "vmbr0"
  }

  vm_disk = {
    file_id = "local:iso/ubuntu-22.04-server-cloudimg-amd64.img"
    size    = 30
  }
}
```

## Requisitos

- Terraform >= 1.0.0
- Provider `bpg/proxmox` >= 0.60
