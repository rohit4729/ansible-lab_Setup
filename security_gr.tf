resource "aws_security_group" "lecture2-2" {
  name        = "lecture2-2"
  description = "It is a security group made by Rohit Mandal"
  vpc_id      = data.aws_vpc.default.id
  ingress {
    description = "created by terraform"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "created by terraform"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "made in 5th sep 2025"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "lecture2-1"
  }

}



