variable "subnet_id" {
    type = string
    description = "The ID of the subnet to launch the EC2 instance in"
}

variable "security_group_id" {
    type = string
    description = "The ID of the security group to associate with the EC2 instance"
}

variable "common_tags" {
    type = map(string)
    description = "A map of common tags to apply to all resources"
}

variable "ami_id" {
    type = string
    description = "The specific AMI to deploy. Leave as 'latest' to automatically fetch the current free-tier Ubuntu AMI."
    default = "latest"
}

variable "instance_type" {
    type = string
    description = "The type of EC2 instance to deploy. The default is 't3.micro', which is eligible for the AWS free tier. Adjust as needed for your use case."
    default = "t3.micro"
}

variable "project_name" {
    type = string
    description = "The name of the project. This will be used in resource naming and tagging."
}