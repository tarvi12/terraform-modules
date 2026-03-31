output "vpc_id" {
    description = "The ID of the VPC."
    value = aws_vpc.main.id
  
}
output "vpc_name" {
    description = "Name of VPC"
    value = aws_vpc.main.tags["Name"]
  
}
output "public_subnet_id" {
    value = aws_subnet.public_subnet.id
}
output "private_subnet_id" {
    value = aws_subnet.private_subnet.id
}
