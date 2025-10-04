resource "aws_instance" "ansible" {
  ami                    = "${data.aws_ami.ubuntu.id}"
  //ami  = "ami-0861f4e788f5069dd"
  instance_type          = "${var.instanceType}"
  key_name               = aws_key_pair.lecture2_1.key_name
  vpc_security_group_ids = [aws_security_group.lecture2-2.id]

 user_data = <<-EOF
   #!/bin/bash
   sudo apt update
   sudo apt install software-properties-common
   sudo add-apt-repository --yes --update ppa:ansible/ansible
   sudo apt install ansible -y
   sudo echo "pc1 ansible_host=1234 ansible_user=ubuntu ansible_ssh_private_key_file=~/.ssh/key.pem" > /etc/ansible/hosts
   touch .ssh/key.pem
                            EOF    

  tags                   = { Name = "ansible" }
  depends_on             = [local_file.tls_private_key_pem]
}


resource "aws_instance" "pc1" {
  ami = data.aws_ami.ubuntu.id
  //ami  = "ami-0861f4e788f5069dd"
  instance_type          = var.instanceType
  key_name               = aws_key_pair.lecture2_1.key_name
  vpc_security_group_ids = [aws_security_group.lecture2-2.id]

  tags                   = { Name = "pc1" }
  # for_each  = toset(var.instance_name)
         

  # tags       = { Name = each.value }
  depends_on = [local_file.tls_private_key_pem]
}


resource "aws_instance" "pc2" {
  ami                    = "${data.aws_ami.ubuntu.id}"
  //ami  = "ami-0861f4e788f5069dd"
  instance_type          = "${var.instanceType}"
  key_name               = aws_key_pair.lecture2_1.key_name
  vpc_security_group_ids = [aws_security_group.lecture2-2.id]

  tags                   = { Name = "pc2" }
  depends_on             = [local_file.tls_private_key_pem]
}