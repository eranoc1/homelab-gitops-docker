variable "image_name" {
  description = "The Docker image to use"
  type        = string
  default     = "cloudflare/cloudflared@sha256:1984c699f48667554b8249e4f4953bf3d217ec20a9f6974a3770fb79712087e4" #2026.12.2
}

variable "container_name" {
  description = "The name of the Docker container"
  type        = string
  default     = "cloudflared"
}

variable "network_mode" {
  description = "The network mode of the Docker container"
  type        = string
  default     = "host"
  
}

variable "tunnel_token" {
  description = "tunnel token"
  type        = string
  default     = ""
  sensitive   = true
}
