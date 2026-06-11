resource "aws_vpc" "myvpc" {
    cidr_block = var.cidr_block
}
resource "aws_subnet" "public_subnet" {
    vpc_id = aws_vpc.myvpc.id
    cidr_block = var.public_cb
    availability_zone = var.az
  
}