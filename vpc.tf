
# VPC configuration
resource "aws_vpc" "samendez" {
  cidr_block = "10.0.0.0/16"
}

# Public subnets configuration
resource "aws_subnet" "samendez_public_subnet" {
  count                   = 2
  cidr_block              = cidrsubnet(aws_vpc.samendez.cidr_block, 8, count.index + 2)
  map_public_ip_on_launch = true
  vpc_id                  = aws_vpc.samendez.id
}

# Private subnets configuration
resource "aws_subnet" "samendez_private_subnet" {
  count                   = 2
  cidr_block              = cidrsubnet(aws_vpc.samendez.cidr_block, 8, count.index)
  map_public_ip_on_launch = false
  vpc_id                  = aws_vpc.samendez.id
}

# Internet gateway configuration
resource "aws_internet_gateway" "samendez" {
  vpc_id = aws_vpc.samendez.id
}

# Route table for public subnets
resource "aws_route_table" "samendez_public_route_table" {
  vpc_id = aws_vpc.samendez.id
}

# Route table for private subnets
resource "aws_route_table" "samendez_private_route_table" {
  vpc_id = aws_vpc.samendez.id
}

# Associating public subnets with public route table
resource "aws_route_table_association" "samendez_public_association" {
  count          = length(aws_subnet.samendez_public_subnet)
  subnet_id      = aws_subnet.samendez_public_subnet[count.index].id
  route_table_id = aws_route_table.samendez_public_route_table.id
}

# Associating private subnets with private route table
resource "aws_route_table_association" "samendez_private_association" {
  count          = length(aws_subnet.samendez_private_subnet)
  subnet_id      = aws_subnet.samendez_private_subnet[count.index].id
  route_table_id = aws_route_table.samendez_private_route_table.id
}

# Creating routes for public route table
resource "aws_route" "samendez_public_route" {
  route_table_id         = aws_route_table.samendez_public_route_table.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.samendez.id
}
