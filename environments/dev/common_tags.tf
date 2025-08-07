locals {
  common_tags = {
    env         = var.env
    project     = var.server_environment
    source      = "terraform"
    contact     = var.contact
    application = var.application
  }
}
