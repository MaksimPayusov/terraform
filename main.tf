#определяем id, имя ВМ, целевой сервер и ресурсы ВМ.
resource "proxmox_vm_qemu" "gitlab" {
 vmid             = 180
 name             = "gitlab"
 target_node      = "payusov"
 args             = "-cpu kvm64"
 vcpus            = 2
 agent            = 1
 cores            = 2
 memory           = 8192
 boot             = "order=scsi0"
 clone            = "ubuntu-template" #выбираем, с какого темплейта клонируем
 full_clone       = true
 scsihw           = "virtio-scsi-single"
 vm_state         = "running"
 automatic_reboot = true

 # cicustom   = "vendor=local:snippets/qemu-guest-agent.yml" #этот момент описан по ссылке выше, если вкратце - мы передаём команды, которые будут введены после старта склонированной ВМ
 # ciupgrade  = true
 # nameserver = ""
 # ipconfig0  = "ip=192.168.0.180/24,gw=192.168.0.1"
 skip_ipv6  = true
 # ciuser     = "alex"
 # cipassword = "1"
 sshkeys    = var.ssh_key
 
#эта секция не используется, нужна для защиты ВМ от случайного удаления при использовании командной строки terraform
 # lifecycle {
 #   prevent_destroy = true
 # }

 serial {
   id = 0
 }

 disks {
   scsi {
     scsi0 {
       disk {
         storage = "local-lvm"
         size    = "32G"
       }
     }
   }
   ide {
     ide2 {
       cloudinit {
         storage = "local-lvm"
       }
     }
   }
 }

 network {
   id     = 0
   bridge = "vmbr0"
   model  = "virtio"
 }
}
