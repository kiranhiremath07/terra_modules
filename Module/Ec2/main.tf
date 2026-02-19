 data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
  
  filter {
    name="virtualization-type"
    values=["hvm"]
  }
}
 
 
 resource "aws_instance" "my_ec2_terra" {
    count = var.instance_count
    ami=data.aws_ami.ubuntu.id
    instance_type = var.instance_type
    key_name = var.pem_key
    tags={
        Name=var.ec2_name
    }
 }

#  resource "aws_instance" "terraform" {
#  // count = var.instance_count
#   ami = "ami-019715e0d74f695be"
#   instance_type = var.instance_type
#   key_name = var.pem_key
#   tags = {
#     name = var.ec2_name
#   }
# }