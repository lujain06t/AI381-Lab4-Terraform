terraform {
  required_version = ">= 1.5.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.7.0"
    }
  }
}

provider "docker" {
  context = var.docker_context
}

resource "docker_image" "api" {
  name         = var.image_name
  keep_locally = true
}

resource "docker_container" "api" {
  name  = "ai381-lab4-terraform-api"
  image = docker_image.api.image_id

  ports {
    internal = 8000
    external = var.external_port
  }

  restart = "unless-stopped"

  labels {
    label = "managed_by"
    value = "terraform"
  }

  labels {
    label = "project"
    value = "AI381-Lab4"
  }
}

