variable "common_tags" {
    type = map(string)
    description = "A map of common tags to apply to all resources"
}

variable "project_name" {
    type = string
    description = "The name of the project, used for tagging and resource naming"
}