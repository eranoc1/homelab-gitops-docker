# Single source of truth for the Docker provider version.
# Every service module symlinks to this file (<module>/versions.tf -> ../versions.tf).
# Child modules must declare kreuzwerker/docker themselves, otherwise Terraform
# assumes hashicorp/docker; the symlink lets them do so without duplicating it.
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.6.0"
    }
  }
}
