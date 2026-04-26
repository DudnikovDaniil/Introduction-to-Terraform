resource "random_password" "mysql_root" {
  length  = 16
  special = false
}

resource "random_password" "mysql_user" {
  length  = 16
  special = false
}

resource "yandex_vpc_network" "default" {
  name = "terraform-network"
}

resource "yandex_vpc_subnet" "default" {
  name           = "terraform-subnet"
  zone           = var.zone
  network_id     = yandex_vpc_network.default.id
  v4_cidr_blocks = ["192.168.10.0/24"]
}

resource "yandex_compute_instance" "vm" {
  name        = "terraform-vm"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores  = 2
    memory = 2
  }

  boot_disk {
    initialize_params {
      image_id = "fd827b91d99psvq5fjit"
      size     = 20
    }
  }

  network_interface {
    subnet_id = yandex_vpc_subnet.default.id
    nat       = true
  }

  metadata = {
    user-data = templatefile("${path.module}/cloud-init.yaml", {
      mysql_root_password = random_password.mysql_root.result
      mysql_user_password = random_password.mysql_user.result
    })
    ssh-keys = "ubuntu:${file("/home/dudnikov-daniil/.ssh/id_rsa.pub")}"
  }
}

output "vm_external_ip" {
  value = yandex_compute_instance.vm.network_interface.0.nat_ip_address
}

output "mysql_root_password" {
  value     = random_password.mysql_root.result
  sensitive = true
}

output "mysql_user_password" {
  value     = random_password.mysql_user.result
  sensitive = true
}
