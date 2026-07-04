build {
  name = "rhel"
  sources = [
    "source.proxmox-iso.rhel9"
  ]

  #Customize the image
  provisioner "shell" {
    script          = "scripts/package_example.sh"
    execute_command = "{{.Vars}} sudo -E env {{.Path}}"
    environment_vars = [
      "BUZZ_SSH_KEY=${var.buzz_ssh_key}",
      "ANSIBLE_SSH_KEY=${var.ansible_ssh_key}",
      "RHEL_ACTIVATION_KEY=${var.rhel_activation_key}",
      "RHEL_ORG_ID=${var.rhel_org_id}"
    ]
  }
}

