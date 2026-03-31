output "public_ec2_instance_id" {
    description = "The ID of the public EC2 instance (bastion host)."
    value = aws_instance.bastion-host.id
}
output "private_ec2_instance_id" {
    description = "The ID of the private EC2 instance."
    value = aws_instance.ec2-instance.id
}
