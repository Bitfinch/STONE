resource "proxmox_virtual_environment_vm" "monitoring" {

  machine = "q35"
  bios    = "ovmf"

  efi_disk {
    datastore_id      = "local-lvm"
    type              = "4m"
    pre_enrolled_keys = false
  }

  name      = "monitoring"
  node_name = var.pve_node
  vm_id     = 200

  clone {
    vm_id = 9000
    full  = true
  }

  agent {
    enabled = true
  }

  cpu {
    cores = 4
    type  = "host"
  }

  memory {
    dedicated = 8192
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    size         = 40
  }

  initialization {
    datastore_id = "local-lvm"

    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }

    user_account {
      username = var.vm_user
      keys = [
        trimspace(file(pathexpand("~/.ssh/iac_ed25519.pub")))
      ]
    }
  }

  network_device {
    bridge = "vmbr0"
    model  = "virtio"
  }
}
