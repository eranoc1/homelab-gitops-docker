module "cloudflared" {
  source    = "./cloudflared"
  providers = { docker.target = docker.homelab }
}
module "transmission" {
  source    = "./transmission"
  providers = { docker.target = docker.homelab }
}
module "plex" {
  source    = "./plex"
  providers = { docker.target = docker.homelab }
}
module "portainer" {
  source    = "./portainer"
  providers = { docker.target = docker.homelab }
}
module "homeassistant" {
  source    = "./homeassistant"
  providers = { docker.target = docker.homelab }
}
module "upsnap" {
  source    = "./upsnap"
  providers = { docker.target = docker.homelab }
}
module "shared" {
  source = "./shared"
}
