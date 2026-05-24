data "aws_ami" "ubuntu_free_tier" {
    most_recent = true
    owners = ["099720109477"] # This is the owner ID for Canonical, the publisher of Ubuntu AMIs. By filtering by this owner, we ensure that we only get official Ubuntu images.

    filter {
        name = "name"
        values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
    }

    filter {
        name = "virtualization-type"
        values = ["hvm"]
    }

}

resource "aws_instance" "server" {
    ami = var.ami_id == "latest" ? data.aws_ami.ubuntu_free_tier.id : var.ami_id
    instance_type = var.instance_type
    subnet_id = var.subnet_id
    # security_groups is expecting a list, so we wrap the variable in square brackets to convert it from a string to a list with one element. For Google, use "network_tags" and for Azure, use "network_interface_ids" to associate the security group
    security_groups = [var.security_group_id] # This is for AWS. For Google, use "network_tags" and for Azure, use "network_interface_ids" to associate the security group

    tags = merge(
        var.common_tags,
        {
            Name = "${var.project_name}-web-server"
        }
    )
}