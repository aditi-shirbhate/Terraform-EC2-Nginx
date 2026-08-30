#output "ec2_public_ip" {
#  value = aws_instance.ec2-aditi[*].public_ip
#}

#output "ec2_public_dns" {
#  value = aws_instance.ec2-aditi.public_dns

#}

#output "ec2_private_dns" {
#  value = aws_instance.ec2-aditi.private_ip

#}

output "ec2_public_ip" {
  value = [
    for instance, k in aws_instance.ec2-aditi : k.public_ip
  ]
}

output "ec2_public_dns" {
  value = [
    for instance, k in aws_instance.ec2-aditi : k.public_dns
  ]
}

output "ec2_private_ip" {
  value = [
    for instance, k in aws_instance.ec2-aditi : k.private_ip
  ]
}