terraform {
  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.120.0"
    }
  }
}

provider "proxmox" {
  endpoint = var.pve_endpoint
  insecure = true
}

data "proxmox_virtual_environment_nodes" "all" {}

output "proxmox_nodes" {
  value = data.proxmox_virtual_environment_nodes.all.names
}

variable "vm_ssh_key_path" {
  type = string
}

variable "pve_endpoint" {
  type = string
}

variable "vm_user" {
  type = string
}

variable "pve_node" {
  type = string
}
