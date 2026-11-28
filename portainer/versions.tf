# Version pin and Docker host configuration live in the root versions.tf.
# The root passes the host in as docker.target (see root main.tf).
terraform {
  required_providers {
    docker = {
      source                = "kreuzwerker/docker"
      configuration_aliases = [docker.target]
    }
  }
}
