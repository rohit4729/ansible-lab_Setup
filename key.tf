resource "tls_private_key" "lecture2_1" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "lecture2_1" {
  key_name   = "lecture2-1"
  public_key = tls_private_key.lecture2_1.public_key_openssh
}

resource "local_file" "tls_private_key_pem" {
  content              = tls_private_key.lecture2_1.private_key_pem
  filename             = "${path.module}/lecture2-1.pem"
  file_permission      = "0400"
  directory_permission = "0700"

}