output "api_url" {
  description = "URL of the Terraform-managed API"
  value       = "http://localhost:${var.external_port}"
}

output "container_name" {
  description = "Terraform-managed Docker container name"
  value       = docker_container.api.name
}

output "image_id" {
  description = "Docker image ID used by the API"
  value       = docker_image.api.image_id
}
