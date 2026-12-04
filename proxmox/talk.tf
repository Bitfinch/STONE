resource "proxmox_virtual_environment_vm" "talk" {
  name        = "infra-talk01"
  description = "STONE - Nextcloud Talk HPB"
  node_name   = var.pve_node
  vm_id       = 101

  started = true
  on_boot = true

  clone {
    vm_id = 9000
    full  = true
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
        trimspace(file(var.vm_ssh_key_path))
      ]
    }
  }
}
