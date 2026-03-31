resource "aws_instance" "bastion-host" {
  ami = var.ami_id
  instance_type = var.instance_type
  key_name = var.key_name
  subnet_id = var.public_subnet_id
  associate_public_ip_address  = true
  vpc_security_group_ids = [aws_security_group.public_sg.id]
  tags = {
    Name = "${var.vpc_name}-pub-ec2"
  }
}
resource "aws_instance" "ec2-instance" {
  ami = var.ami_id
  instance_type = var.instance_type
  key_name = var.key_name
  subnet_id = var.private_subnet_id
  vpc_security_group_ids = [aws_security_group.private_sg.id]
  iam_instance_profile = var.iam_instance_profile
  tags = {
    Name = "${var.vpc_name}-priv-ec2"
  }
}
resource "aws_security_group" "public_sg" {
  name = "${var.vpc_name}-public-sg"
  description = "Security group for public EC2 instance (bastion host)"
  vpc_id = var.vpc_id

  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  ##[0.0.0.0/0] means anyone on internet can try to access your instance
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
resource "aws_security_group" "private_sg" {
  name = "${var.vpc_name}-private-sg"
  description = "Security group for private EC2 instance (bastion host)"
  vpc_id = var.vpc_id

  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = var.allowed_ssh_ip
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}