resource "proxmox_virtual_environment_vm" "pxe" {
  name      = "pxe"
  node_name = var.pve_node
  vm_id     = 201

  clone {
    vm_id = 9000
    full  = true
  }

  machine = "q35"
  bios    = "ovmf"

  efi_disk {
    datastore_id = "local-lvm"
    type         = "4m"
  }

  cpu {
    cores = 2
    type  = "host"
  }

  memory {
    dedicated = 2048
  }

  disk {
    datastore_id = "local-lvm"
    interface    = "scsi0"
    size         = 32
  }

  network_device {
    bridge = "vmbr0"
    model  = "virtio"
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

  agent {
    enabled = false
  }

  started = true
  on_boot = true
}
