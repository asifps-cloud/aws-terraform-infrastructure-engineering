#Create the VPC
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"

  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "engineering-vpc"
  }
}

#Create the private application subnet
resource "aws_subnet" "app" {
  vpc_id = aws_vpc.main.id

  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = false

  tags = {
    Name = "engineering-app-subnet"
  }
}

#Create the private database subnet
resource "aws_subnet" "db" {
  vpc_id = aws_vpc.main.id

  cidr_block              = "10.0.2.0/24"
  availability_zone       = "ap-south-1a"
  map_public_ip_on_launch = false

  tags = {
    Name = "engineering-db-subnet"
  }
}

