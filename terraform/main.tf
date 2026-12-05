resource "proxmox_virtual_environment_vm" "venomlab" {
  name        = "venomlab-devpira-2026"
  vm_id       = 250
  node_name   = "thanos"
  description = "VM pratica do homelab para o DEVPIRA Festival 2026."
  tags        = ["venomlab", "devpira-2026", "terraform", "demo"]
  on_boot     = false
  started     = true

  clone {
    vm_id = 9001
    full  = true
  }
  agent {
    enabled = true
    timeout = "2m"
  }
  cpu {
    cores = 2
    type  = "host"
  }
  memory {
    dedicated = 4096
  }

  disk {
    datastore_id = "vmdata"
    interface    = "scsi0"
    size         = 40
    discard      = "on"
    iothread     = true
    ssd          = true
  }

  network_device {
    bridge = "vmbr1"
    model  = "virtio"
  }

  initialization {
    datastore_id = "vmdata"
    ip_config {
      ipv4 {
        address = "172.16.16.150/24"
        gateway = "172.16.16.1"
      }
    }
    dns {
      servers = ["172.16.16.1", "8.8.8.8"]
    }
    user_account {
      username = "rosnertech"
      password = var.rosnertech_password
      keys     = [var.ssh_public_key]
    }
  }
  operating_system {
    type = "l26"
  }
}
