output "ipAddpriAnsi" {
  value = aws_instance.ansible.private_ip
}

output "ansiPub" {
  value = aws_instance.ansible.public_ip
}

output "ipAddpriPC1" {
  value = aws_instance.pc1.private_ip
}

output "pc1Pub" {
  value = aws_instance.pc1.public_ip
}
output "ipAddpriPC2" {
  value = aws_instance.pc2.private_ip
}
output "pc2Pub" {
  value = aws_instance.pc2.public_ip
}