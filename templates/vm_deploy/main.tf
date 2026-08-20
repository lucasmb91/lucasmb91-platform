terraform {
  required_version = ">= 1.0.0"

  backend "local" {
    # Arquivo de estado salvo localmente no WSL conforme solicitado
    path = "/home/lucasmb91/states/terraform.tfstate"
  }

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.60"
    }
  }
}

provider "proxmox" {
  # As credenciais e endpoint de conexão com o Proxmox devem ser passados via 
  # variáveis de ambiente (export PROXMOX_VE_ENDPOINT, PROXMOX_VE_USERNAME, etc)
  # para não ficarem expostos no código.
}

module "rhel_vm" {
  source = "../modules/proxmox"

  vm_general = {
    name      = var.vm_name
    node_name = var.node_name
  }

  vm_sizing = {
    cpu_cores = var.cpu_cores
    memory    = var.memory
  }

  vm_disk = {
    file_id = var.template_file_id
    size    = var.os_disk_size
  }

  additional_disks = {
    "data_disk" = {
      interface = "scsi1"
      size      = var.data_disk_size
    }
  }
}
