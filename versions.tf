# Single source of truth for the Docker provider version and Docker hosts.
# Each Docker host is an aliased provider. Modules receive one through
# `providers = { docker.target = docker.<alias> }` in main.tf.
# To add a host, add another aliased provider block here.
terraform {
  required_version = ">= 1.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "3.0.2"
    }
  }
}

provider "docker" {
  alias = "homelab"
  host  = "unix:///var/run/docker.sock"
}
