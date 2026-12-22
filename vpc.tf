resource "aws_vpc" "this" {
  cidr_block = var.vpc_cidr

  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = var.project_name
  }
}

resource "aws_vpc_ipv4_cidr_block_association" "this" {
  count      = length(var.vpc_additional_cidr)
  vpc_id     = aws_vpc.this.id
  cidr_block = var.vpc_additional_cidr[count.index]
}
