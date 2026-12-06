variable "image_name" {
  description = "Existing local Docker image for the AI381 API"
  type        = string
  default     = "churn-api:local"
}

variable "external_port" {
  description = "Host port for the Terraform-managed API"
  type        = number
  default     = 8001
}

variable "docker_context" {
  description = "Docker context used by the Terraform provider"
  type        = string
  default     = "desktop-linux"
}
