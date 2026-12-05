variable "proxmox_endpoint" { type = string }

variable "proxmox_api_token" {
  type      = string
  sensitive = true
}

variable "proxmox_insecure" {
  type    = bool
  default = true
}

variable "ssh_public_key" { type = string }

variable "rosnertech_password" {
  type      = string
  sensitive = true
}
