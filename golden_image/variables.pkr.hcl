variable "gitVersion" {
  type    = string
  default = "1.0.0"
}

variable "armSubscriptionId" {
  type    = string
  default = "${env("ARM_SUBSCRIPTION_ID")}"
}

variable "armTenantId" {
  type    = string
  default = "${env("ARM_TENANT_ID")}"
}

variable "armClientId" {
  type    = string
  default = "${env("ARM_CLIENT_ID")}"
}

variable "armClientSecret" {
  type    = string
  default = "${env("ARM_CLIENT_SECRET")}"
}

variable "armResourceGroup" {
  type    = string
  default = "${env("ARM_RESOURCE_GROUP")}"
}

variable "buzz_ssh_key" {
  type    = string
  default = "${env("BUZZ_SSH_KEY")}"
}

variable "ansible_ssh_key" {
  type    = string
  default = "${env("ANSIBLE_SSH_KEY")}"
}

variable "rhel_activation_key" {
  type    = string
  default = "${env("RHEL_ACTIVATION_KEY")}"
}

variable "rhel_org_id" {
  type    = string
  default = "${env("RHEL_ORG_ID")}"
}

# Proxmox API Connection
variable "proxmox_url" {
  type    = string
  default = "${env("PROXMOX_URL")}"
}

variable "proxmox_username" {
  type    = string
  default = "${env("PROXMOX_USERNAME")}"
}

variable "proxmox_password" {
  type    = string
  default = "${env("PROXMOX_PASSWORD")}"
}

variable "proxmox_node" {
  type    = string
  default = "${env("PROXMOX_NODE")}"
}

variable "webserver_ip" {
  type    = string
  default = "${env("WEBSERVER_IP")}"
}