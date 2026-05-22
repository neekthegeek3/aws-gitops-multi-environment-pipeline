# 1 VPC, 1 Subnet, 1 Security Group

resource "aws_vpc" "my_vpc" { # resource for Google: "google_compute_network" or for Azure: "azurerm_virtual_network"
  cidr_block = "10.0.0.0/16"
  enable_dns_support = true
  enable_dns_hostnames = true

    tags = merge(
        var.common_tags,
        {
            Name = "${var.project_name}-vpc"
        }
    )
}

# Google requires:              Azure requires:
# 1. name                       1. name
# 2. auto_create_subnetworks    2. location
# 3. routing_mode               3. resource_group_name
# 4. description                4. address_space (similar to subnets in AWS)
# 5. mtu                        5. an additional resource "azurerm_subnet" for subnets in Azure is required

resource "aws_subnet" "public_subnet" { # resource for Google: "google_compute_subnetwork" or for Azure: "azurerm_subnet"
  vpc_id = aws_vpc.my_vpc.id
  cidr_block = "10.0.1.0/24"
  map_public_ip_on_launch = true

    tags = merge(
        var.common_tags,
        {
            Name = "${var.project_name}-public-subnet-1"
        }
    )
}

resource "aws_security_group" "my_sg" { # resource for Google: "google_compute_firewall" or for Azure: "azurerm_network_security_group"
  name = "my-security-group"
  description = "Allow SSH and HTTP"
  vpc_id = aws_vpc.my_vpc.id

  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
