variable "rsa_bits" {
  type    = number
  default = 4096
}

variable "key_name" {
  description = "Desired name of AWS key pair"
}

variable "proj_and_env_name" {
  description = "Project Name and Project Env Name"
}

variable "server_environment" {
  description = "The name of the environment in which the resources are created"
}