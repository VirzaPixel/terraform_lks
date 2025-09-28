# Terraform

# VPC
resource "aws_vpc" "virza_vpc" {
  cidr_block       = "25.0.0.0/16"
  enable_dns_hostnames = true

  tags = {
    Name = "virza-vpc"
  }
}

# Subnet Public
resource "aws_subnet" "virza_public_subnet_1a" {
  vpc_id     = aws_vpc.virza_vpc.id
  cidr_block = "25.0.1.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "virza-public-subnet-1a"
  }
}

resource "aws_subnet" "virza_public_subnet_1b" {
  vpc_id     = aws_vpc.virza_vpc.id
  cidr_block = "25.0.2.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "virza-public-subnet-1b"
  }
}

# Subnet Private
resource "aws_subnet" "virza_private_subnet_1a" {
  vpc_id     = aws_vpc.virza_vpc.id
  cidr_block = "25.0.3.0/24"
  availability_zone = "us-east-1a"

  tags = {
    Name = "virza-private-subnet-1a"
  }
}

resource "aws_subnet" "virza_private_subnet_1b" {
  vpc_id     = aws_vpc.virza_vpc.id
  cidr_block = "25.0.4.0/24"
  availability_zone = "us-east-1b"

  tags = {
    Name = "virza-private-subnet-1b"
  }
}

# Internet Gateway (igw)
resource "aws_internet_gateway" "virza_igw" {
  vpc_id = aws_vpc.virza_vpc.id

  tags = {
    Name = "virza-igw"
  }
}

# Elastic IP (alamat ipv4)
resource "aws_eip" "virza_eip" {
    domain = "vpc"
}

# Nat Gateway (nat)
resource "aws_nat_gateway" "virza_nat" {
  allocation_id = aws_eip.virza_eip.id
  subnet_id     = aws_subnet.virza_public_subnet_1a.id

  tags = {
    Name = "virza-nat"
  }
}

# Route Table Public, sekalian menyambungkan route table ke igw
resource "aws_route_table" "virza_rtb_public" {
  vpc_id = aws_vpc.virza_vpc.id

  # sambung ke igw
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.virza_igw.id
  }

  tags = {
    Name = "virza-rtb-public"
  }
}

# Route Table Private, sekalian menyambungkan route table ke nat gateway
resource "aws_route_table" "virza_rtb_private" {
  vpc_id = aws_vpc.virza_vpc.id

  # sambung ke nat gateway
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.virza_nat.id
  }

  tags = {
    Name = "virza-rtb-private"
  }
}

# Association Subnet Public
resource "aws_route_table_association" "virza_public_subnet_1a_association" {
  subnet_id      = aws_subnet.virza_public_subnet_1a.id
  route_table_id = aws_route_table.virza_rtb_public.id
}

resource "aws_route_table_association" "virza_public_subnet_1b_association" {
  subnet_id      = aws_subnet.virza_public_subnet_1b.id
  route_table_id = aws_route_table.virza_rtb_public.id
}

# Association Subnet Private
resource "aws_route_table_association" "virza_private_subnet_1a_association" {
  subnet_id      = aws_subnet.virza_private_subnet_1a.id
  route_table_id = aws_route_table.virza_rtb_private.id
}

resource "aws_route_table_association" "virza_private_subnet_1b_association" {
  subnet_id      = aws_subnet.virza_private_subnet_1b.id
  route_table_id = aws_route_table.virza_rtb_private.id
}