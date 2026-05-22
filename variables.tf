variable "region" {
    type = string
}

variable "environment" {
    type = string
}

variable "bucket_name" {
    type = string
}

variable "backend_table_name" {
    type = string
}

variable "instance_type" {
    type = string
    default = "t3.micro"
    description = "The type of EC2 instance to deploy. The default is 't3.micro', which is eligible for the AWS free tier. Adjust as needed for your use case."
}

variable "ami_id" {
    type = string
    description = "The ID of the Amazon Machine Image (AMI) to use for the EC2 instance. You can find suitable AMIs in the AWS Management Console or using the AWS CLI. For example, you might use an Amazon Linux 2 AMI or an Ubuntu Server AMI."
    default = "latest"  # You can replace this with a specific AMI ID if you want to ensure consistency across deployments.
}