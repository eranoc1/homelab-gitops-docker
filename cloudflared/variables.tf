variable "image_name" {
  description = "The Docker image to use"
  type        = string
  default     = "cloudflare/cloudflared@sha256:cfe98613e211b393c5dd7dfd7adc4d302a16d87d7601b5f193edf343cc1e0254" #2026.12.0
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
