source "amazon-ebs" "rhel10" {
  ami_name      = "rhel-10-${var.gitVersion}"
  instance_type = "t3.micro"
  region        = "us-east-1"

  source_ami_filter {
    filters = {
      name                = "RHEL-10*x86_64*"
      root-device-type    = "ebs"
      virtualization-type = "hvm"
    }
    most_recent = true
    owners      = ["309956199498"] #ID Oficial da RedHat
  }

  ssh_username = "ec2-user"
}

source "azure-arm" "rhel10" {
  managed_image_name                = "rhel-10-${var.gitVersion}"
  managed_image_resource_group_name = var.armResourceGroup
  build_resource_group_name         = var.armResourceGroup
  vm_size                           = "Standard_B2s_v2"

  subscription_id = var.armSubscriptionId
  tenant_id       = var.armTenantId
  client_id       = var.armClientId
  client_secret   = var.armClientSecret

  os_type         = "Linux"
  image_publisher = "RedHat"
  image_offer     = "RHEL"
  image_sku       = "10-lvm-gen2"
}

source "proxmox-iso" "rhel10" {
  # API Connection
  proxmox_url              = var.proxmox_url
  username                 = var.proxmox_username
  password                 = var.proxmox_password
  node                     = var.proxmox_node
  insecure_skip_tls_verify = true
  scsi_controller = "virtio-scsi-single"

  boot_command = [
    "<up>e",
    "<down><down><end>",
    " inst.text inst.ks=http://${var.webserver_ip}/ks_10.cfg",
    "<wait5>",
    "<f10>"
  ]

  boot_iso {
      type     = "scsi"
      iso_file = "local:iso/rhel-10.2-x86_64-dvd.iso"
      unmount  = true
  }

  disks {
    type = "scsi"
    disk_size = "20G"
    storage_pool = "thinpool"
    io_thread = true
  }

  network_adapters {
    model = "virtio"
    bridge = "vmbr0"
  }

  memory               = 8192
  cores                = 2
  sockets              = 2
  cpu_type             = "host"

  ssh_timeout            = "60m"
  ssh_username           = "root"
  ssh_password           = "root123"
  ssh_port               = 22

  template_name          = "rhel-10-${var.gitVersion}"
}

source "proxmox-iso" "rhel9" {
  # API Connection
  proxmox_url              = var.proxmox_url
  username                 = var.proxmox_username
  password                 = var.proxmox_password
  node                     = var.proxmox_node
  insecure_skip_tls_verify = true
  scsi_controller = "virtio-scsi-single"

  boot_command = [
    "<up><tab>",
    " inst.ks=http://${var.webserver_ip}/ks_9.cfg",
    "<enter>"
  ]

  boot_iso {
      type     = "scsi"
      iso_file = "local:iso/rhel-9.8-x86_64-dvd.iso"
      unmount  = true
  }

  disks {
    type = "scsi"
    disk_size = "20G"
    storage_pool = "thinpool"
    io_thread = true
  }

  network_adapters {
    model = "virtio"
    bridge = "vmbr0"
  }

  memory               = 8192
  cores                = 2
  sockets              = 2
  cpu_type             = "host"

  ssh_timeout            = "60m"
  ssh_username           = "root"
  ssh_password           = "root123"
  ssh_port               = 22

  template_name          = "rhel-9-${var.gitVersion}"
}

source "proxmox-iso" "rhel7" {
  # API Connection
  proxmox_url              = var.proxmox_url
  username                 = var.proxmox_username
  password                 = var.proxmox_password
  node                     = var.proxmox_node
  insecure_skip_tls_verify = true
  scsi_controller = "virtio-scsi-single"

  boot_command = [
    "<up><tab>",
    " inst.text inst.ks=http://${var.webserver_ip}/ks_7.cfg",
    "<enter>"
  ]

  boot_iso {
      type     = "scsi"
      iso_file = "local:iso/rhel-server-7.9-x86_64-dvd.iso"
      unmount  = true
  }

  disks {
    type = "scsi"
    disk_size = "20G"
    storage_pool = "thinpool"
    io_thread = true
  }

  network_adapters {
    model = "virtio"
    bridge = "vmbr0"
  }

  memory               = 8192
  cores                = 2
  sockets              = 2
  cpu_type             = "host"

  ssh_timeout            = "60m"
  ssh_username           = "root"
  ssh_password           = "root123"
  ssh_port               = 22

  template_name          = "rhel-7-${var.gitVersion}"
}

source "proxmox-iso" "fedora44" {
  # API Connection
  proxmox_url              = var.proxmox_url
  username                 = var.proxmox_username
  password                 = var.proxmox_password
  node                     = var.proxmox_node
  insecure_skip_tls_verify = true
  scsi_controller = "virtio-scsi-single"

  boot_command = [
    "<up>e",
    "<down><down><end>",
    " inst.text inst.ks=http://${var.webserver_ip}/fedora_ks.cfg",
    "<wait5>",
    "<f10>"
  ]

  boot_iso {
      type     = "scsi"
      iso_file = "local:iso/Fedora-Server-dvd-x86_64-44-1_7.iso"
      unmount  = true
  }

  disks {
    type = "scsi"
    disk_size = "20G"
    storage_pool = "thinpool"
    io_thread = true
  }

  network_adapters {
    model = "virtio"
    bridge = "vmbr0"
  }

  memory               = 8192
  cores                = 2
  sockets              = 2
  cpu_type             = "host"

  ssh_timeout            = "60m"
  ssh_username           = "root"
  ssh_password           = "root123"
  ssh_port               = 22

  template_name          = "fedora-44-${var.gitVersion}"
}