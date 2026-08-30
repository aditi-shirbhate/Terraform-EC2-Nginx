# key pair (login)

resource "aws_key_pair" "deployer" {
  key_name   = "Ec2 key_name"
  public_key = file("terra-key-ec2.pub")

}

# VPC & Security group

resource "aws_default_vpc" "default" {

}

resource "aws_security_group" "my_security_group" {
  name        = "automate sg"
  description = "port opening"
  vpc_id      = aws_default_vpc.default.id #interpolation

  #inbound rules
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]

  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  #outbound rules
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]

  }

}
# ec2 instance
resource "aws_instance" "ec2-aditi" {
  for_each = tomap({
    "Aws-aditi-instance" = "t2.micro",
    Aws-aditi-instance-medium = "t2.medium"
  })
  key_name        = aws_key_pair.deployer.key_name
  security_groups = [aws_security_group.my_security_group.name]
  #instance_type   = var.ec2_instance_type
  instance_type = each.value
  ami             = var.ec2_ami_id
  user_data       = file("nginx.sh")

  root_block_device {
    volume_size = var.ec2_root_size
    volume_type = "gp3"
  }

  tags = {
    #Name = "Aws-aditi-instance"
    Name = each.key
  }

}