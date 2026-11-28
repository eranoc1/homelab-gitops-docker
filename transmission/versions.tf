# Version pin and provider configuration live in the root versions.tf.
terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}
