#тут вписываем свой ssh ключ
variable "ssh_key" {
 description = "My SSH public key"
 type        = string
 default     = "SSH_PUBLIC_KEY"
}

variable "password" {
 description = "my PVE password"
 type        = string
 default     = "PASS"
}
