
# ==========================================
# AIOps Sentinel - AWS Infrastructure
# Main Terraform Configuration
# ==========================================

# Get available Availability Zones
data "aws_availability_zones" "available" {
  state = "available"
}

# ==========================================
# 1. AWS VPC
# ==========================================

resource "aws_vpc" "aiops_vpc" {
  cidr_block           = "10.10.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "aiops-sentinel-vpc"
  }
}

# ==========================================
# 2. Public Subnet
# ==========================================

resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.aiops_vpc.id
  cidr_block              = "10.10.1.0/24"
  availability_zone      = data.aws_availability_zones.available.names[0]
  map_public_ip_on_launch = true

  tags = {
    Name = "aiops-sentinel-public-subnet"
    Type = "Public"
  }
}

# ==========================================
# 3. Internet Gateway
# ==========================================

resource "aws_internet_gateway" "aiops_igw" {
  vpc_id = aws_vpc.aiops_vpc.id

  tags = {
    Name = "aiops-sentinel-igw"
  }
}

# ==========================================
# 4. Public Route Table
# ==========================================

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.aiops_vpc.id

  tags = {
    Name = "aiops-sentinel-public-rt"
  }
}

# Internet Route
resource "aws_route" "internet_route" {
  route_table_id         = aws_route_table.public_rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.aiops_igw.id
}

# ==========================================
# 5. Route Table Association
# ==========================================

resource "aws_route_table_association" "public_association" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_rt.id
}

# ==========================================
# 6. Security Group
# ==========================================

resource "aws_security_group" "aiops_sg" {
  name        = "aiops-sentinel-sg"
  description = "Security group for AIOps Sentinel"
  vpc_id      = aws_vpc.aiops_vpc.id

  # No inbound access until application
  # access rules are configured securely.

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "aiops-sentinel-security-group"
  }
}
