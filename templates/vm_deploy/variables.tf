variable "vm_name" {
  description = "Nome da máquina virtual"
  type        = string
  default     = "rhel-server-01"
}

variable "node_name" {
  description = "Node do Proxmox para o deploy"
  type        = string
  default     = "pve-01"
}

variable "cpu_cores" {
  description = "Quantidade de CPU cores"
  type        = number
  default     = 4
}

variable "memory" {
  description = "Quantidade de memória RAM em MB"
  type        = number
  default     = 16384 # 16 GB
}

variable "os_disk_size" {
  description = "Tamanho do disco do SO em GB"
  type        = number
  default     = 20
}

variable "template_file_id" {
  description = "ID do arquivo de template (ex: local:iso/rhel9.img)"
  type        = string
  default     = "local:iso/rhel9.img"
}

variable "data_disk_size" {
  description = "Tamanho do disco adicional de dados em GB"
  type        = number
  default     = 100
}
