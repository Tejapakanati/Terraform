resource "aws_instance" "virginia_server" {
ami = var.virginia_ami
instance_type = var.virginia_it
availability_zone = var.virginia_az
vpc_security_group_ids = [aws_security_group.virginia_sg.id]

tags = {
  Name = var.virginia_name
}
}

resource "aws_instance" "ohio_server" {
provider = aws.ohio
ami = var.ohio_ami
instance_type = var.ohio_it
availability_zone = var.ohio_az
vpc_security_group_ids = [aws_security_group.ohio_sg.id]

tags = {
  Name = var.ohio_name
}
}

resource "aws_instance" "california_server" {
provider = aws.california
ami = var.california_ami
instance_type = var.california_it
availability_zone = var.california_az
vpc_security_group_ids = [aws_security_group.california_sg.id]

tags = {
  Name = var.california_name
}
}
