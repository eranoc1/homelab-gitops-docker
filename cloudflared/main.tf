# Pulls the digest-pinned image and exposes its local image ID, so the
# container's stored "image" value matches the config and is not replaced
# on every run. keep_locally avoids deleting the image on destroy.
resource "docker_image" "cloudflared" {
  name         = var.image_name
  keep_locally = true
}

resource "docker_container" "cloudflared" {
  name  = var.container_name 
  image = docker_image.cloudflared.image_id
  network_mode = var.network_mode
  restart = "unless-stopped"
  command = [
    "tunnel",
    "--no-autoupdate",
    "run",
    "--token",
    var.tunnel_token
  ]
}
