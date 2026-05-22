variable "region" {
    type = string
    default = "us-west-1"
}

variable "environment" {
    type = string
    default = "production"
}

variable "bucket_name" {
    type = string
    default = "dom-state-terraform-bucket-v1"
}