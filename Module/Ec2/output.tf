output "public_ip" {
    value = aws_instance.my_ec2_terra[*].public_ip
  
}

# output "aws_public" {
#   value = aws_instance.terraform[*].public_ip
# }