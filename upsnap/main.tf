# Pulls the digest-pinned image and exposes its local image ID, so the
# container's stored "image" value matches the config and is not replaced
# on every run. keep_locally avoids deleting the image on destroy.
resource "docker_image" "upsnap" {
  name         = var.upsnap_image_name
  keep_locally = true
}

resource "docker_container" "upsnap" {
    name = var.upsnap_container_name
    image = docker_image.upsnap.image_id
    network_mode = var.upsnap_network_mode
    restart = "unless-stopped"
    #user = "${var.upsnap_puid}:${var.upsnap_pgid}"
    env = [
            "TZ=${var.upsnap_tz}",
            #"UPSNAP_PING_PRIVILEGED=${var.upsnap_ping_privileged}",
    ]
    volumes {
        volume_name    = var.upsnap_volume_name1
        container_path = var.upsnap_container_path1
    }
  
}