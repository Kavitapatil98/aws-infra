variable "bucket_name" {
  description = "Name for the S3 bucket"
  type        = string
}

variable "logs_name" {
  description = "Name of the Logs"
}

variable "contact" {
  description = "Support contact information"
}


variable "application" {
  description = "The name of the application the resource is deployed for"
}

variable "env" {
  description = "The environment the resource is deployed for"
}