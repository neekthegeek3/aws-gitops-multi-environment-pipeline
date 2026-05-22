output "subnet_id" {
    value = aws_subnet.public_subnet.id
    description = "The ID of the public subnet in our VPC"
}

output "security_group_id" {
    value = aws_security_group.my_sg.id
    description = "The ID of the security group in our VPC"
}