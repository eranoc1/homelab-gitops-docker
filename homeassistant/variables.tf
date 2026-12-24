variable "homeassistant_image_name" {
  description = "The Docker image to use"
  type        = string
  default     = "ghcr.io/home-assistant/home-assistant@sha256:fa89e5dd48140095bf5294949a4c8fdf5fd1bcf25bd2ef5b94638a68a140bbae" #2026.12.3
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



