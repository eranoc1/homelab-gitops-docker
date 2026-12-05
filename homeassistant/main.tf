# Pulls the digest-pinned image and exposes its local image ID, so the
# container's stored "image" value matches the config and is not replaced
# on every run. keep_locally avoids deleting the image on destroy.
resource "docker_image" "homeassistant" {
  name         = var.homeassistant_image_name
  keep_locally = true
}

resource "docker_container" "homeassistant" {
    name = var.homeassistant_container_name
    image = docker_image.homeassistant.image_id
    network_mode = var.homeassistant_network_mode
    restart = "unless-stopped"
    privileged = true
    labels {
        label = "service"
        value = "homeassistant"
    }
    env = [
            "TZ=${var.homeassistant_tz}",
    ]
    volumes {
        volume_name    = var.homeassistant_volume_name1
        container_path = var.homeassistant_container_path1
    }
    volumes {
        volume_name    = var.homeassistant_volume_name2
        container_path = var.homeassistant_container_path2
        read_only      = "true"
    }

}