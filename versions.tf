# Single source of truth for the Docker provider.
# Child modules declare only the provider source (required by Terraform for
# non-hashicorp providers) and inherit this version pin and configuration.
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
  host = "unix:///var/run/docker.sock"
}
