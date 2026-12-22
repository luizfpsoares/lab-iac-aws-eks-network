resource "aws_eip" "ngw" {
  count  = length(var.public_subnets)
  domain = "vpc"

  tags = {
    Name = format("%s-%s-eip", var.project_name, var.public_subnets[count.index].availability_zone)
  }
}
