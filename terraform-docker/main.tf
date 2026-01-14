
# this tutorial is for docker provider to create nginx container

terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}
resource "docker_image" "nginx" {
  name        = "nginx:latest"
  keep_locally = false  
}
resource "docker_container" "nginx" {
  name  = "nginx-server"
  image = docker_image.nginx.image_id  # Reference the Docker image created earlier
  ports {
    internal = 80
    external = 8080
  }
}