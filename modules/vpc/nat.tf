###############NAT###########################
resource "aws_eip" "nat" {
  domain     = "vpc"
  depends_on = [aws_internet_gateway.igw]
  tags = {
    Name = "elastic ip for NAT"
  }
}

resource "aws_nat_gateway" "main" {
  depends_on    = [aws_internet_gateway.igw]
  subnet_id     = aws_subnet.public_01.id
  allocation_id = aws_eip.nat.id
  tags = {
    Name = "NAT gateway"
  }
}
