resource "aws_vpc" "main" {
    cidr_block = var.cidr_block
    tags = {
        Name = var.vpc_name
    }
}
resource "aws_subnet" "public_subnet" {
    vpc_id = aws_vpc.main.id
    cidr_block = var.public_subnet_cidr
    map_public_ip_on_launch = true
        tags = {
            Name = "${var.vpc_name}-public-subnet"
        }

}

resource "aws_subnet" "private_subnet" {
    vpc_id = aws_vpc.main.id
    cidr_block = var.private_subnet_cidr
  tags = {
        Name = "${var.vpc_name}-private-subnet"
    }
}
resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.main.id
    tags = {
        Name = "${var.vpc_name}-igw"
    }
}

resource "aws_eip" "nat_gateway_eip" {
    domain = "vpc"
}

  
resource "aws_nat_gateway" "nat_gateway" {
    allocation_id = aws_eip.nat_gateway_eip.id
    subnet_id = aws_subnet.public_subnet.id
    tags = {
      Name = "${var.vpc_name}-nat"
    }
    depends_on = [aws_internet_gateway.igw]
  
}
resource "aws_route_table" "public_route_table" {
    vpc_id = aws_vpc.main.id
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.igw.id
    }
    tags = {
        Name = "${var.vpc_name}-public-rt"
    }
}
resource "aws_route_table" "private_route_table" {
    vpc_id = aws_vpc.main.id
    route {
        cidr_block = "0.0.0.0/0"
        nat_gateway_id = aws_nat_gateway.nat_gateway.id
        }
    tags = {
        Name = "${var.vpc_name}-private-rt"
    }
}   
resource "aws_route_table_association" "associate_public_subnet" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_route_table.id
}
resource "aws_route_table_association" "associate_private_subnet" {
  subnet_id      = aws_subnet.private_subnet.id
  route_table_id = aws_route_table.private_route_table.id
}