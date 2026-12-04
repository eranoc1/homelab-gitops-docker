variable "homeassistant_image_name" {
  description = "The Docker image to use"
  type        = string
  default     = "ghcr.io/home-assistant/home-assistant@sha256:c9919da0a62f34530d1c640e15c4ec145e86360e22c30d6c55fb59304824f6b6" #2026.12.0
}

variable "homeassistant_container_name" {
  description = "The name of the Docker container"
  type        = string
  default     = "homeassistant"
}

variable "homeassistant_network_mode" {
  description = "The network mode for the container"
  type        = string
  default     = "host"
}

variable "homeassistant_tz" {
  description = "The timezone for the container"
  type        = string
  default     = "Asia/Jerusalem"
}
variable "homeassistant_volume_name1" {
    description = "The name of the first volume"
    type        = string
    default     = "homeassistantconfig"
}

variable "homeassistant_container_path1" {
    description = "The path inside the container for the first volume"
    type        = string
    default     = "/config"
  
}
variable "homeassistant_volume_name2" {
    description = "The name of the first volume"
    type        = string
    default     = "/run/dbus"
}

variable "homeassistant_container_path2" {
    description = "The path inside the container for the first volume"
    type        = string
    default     = "/run/dbus"
  
}



