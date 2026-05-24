variable "common_tags" {
    type = map(string)
    description = "A map of common tags to apply to all resources"
}

variable "backend_table_name" {
    type = string
    description = "The name of the DynamoDB table to use for Terraform state locking"
    default = "var.backend_table_name"
}

variable "project_name" {
    type = string
    description = "The name of the project, used for tagging and resource naming"
}

variable "environment" {
    type = string
    description = "The environment for which to create resources (e.g., dev, staging, prod)"
}