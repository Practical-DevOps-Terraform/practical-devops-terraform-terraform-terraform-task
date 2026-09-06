terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.5.0"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

resource "docker_image" "nginx_image" {
  name = "nginx"
  build {
    context = "."
  }
}

resource "docker_container" "nginx_container" {
  name  = "nginx"
  image = docker_image.nginx_image.image_id
  ports {
    internal = 80
    external = 8080
  }
}

resource "docker_image" "mariadb_image" {
  name = "mariadb:latest"
}

resource "docker_container" "mariadb_container" {
  name = "mariadb"
  image = docker_image.mariadb_image.image_id
  env = [
    "MARIADB_ROOT_PASSWORD=${var.db_root_password}"
  ]
}
