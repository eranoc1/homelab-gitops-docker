terraform {
  # State lives outside the checkout (bind-mounted into the runner container),
  # so actions/checkout's "git clean -ffdx" no longer deletes it.
  backend "local" {
    path = "/home/runner/terraform.tfstate"
  }
}

module "cloudflared" {
  source = "./cloudflared"
}
module "transmission" {
   source = "./transmission"
}
module "plex" {
  source = "./plex"
}
module "portainer" {
  source = "./portainer"
}
module "homeassistant" {
  source = "./homeassistant"
}
module "upsnap" {
  source = "./upsnap"
}
module "shared" {
  source = "./shared"
}
