terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

resource "random_password" "random_string" {
  length  = 16
  special = false
}

resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = true
}

resource "docker_container" "nginx" {
  name  = "hello_world"
  image = docker_image.nginx.image_id
  ports {
    internal = 80
    external = 9090
  }
  env = [
    "EXAMPLE_VAR=test"
  ]
}
