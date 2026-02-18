output "public_ip" {
    value = aws_instance.my_ec2_terra[*].public_ip
  
}