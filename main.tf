locals {
    project_name = "DevOps-Project"
    common_tags = {
        Environment = var.environment
        ManagedBy = "Terraform"
    }
}

module "vpc" {
    source = "./modules/vpc"
    common_tags = local.common_tags
    project_name = local.project_name
}

module "ec2" {
    source = "./modules/web"
    subnet_id = module.vpc.subnet_id
    security_group_id = module.vpc.security_group_id
    project_name = local.project_name
    common_tags = local.common_tags
}

module "database" {
    source = "./modules/database"
    common_tags = local.common_tags
    project_name = local.project_name
    environment = var.environment
}

module "web" {
    source = "./modules/web"
    subnet_id = module.vpc.subnet_id
    security_group_id = module.vpc.security_group_id
    project_name = local.project_name
    common_tags = local.common_tags
    ami_id = var.ami_id
    instance_type = var.instance_type
}