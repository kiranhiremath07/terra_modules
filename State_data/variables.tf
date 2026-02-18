variable "root_instance_type" {
    type=string
    default = "t2.micro"
}

variable "root_key_name" {
    type=string
    default = "K8s"
}

variable "root_ec2_name" {
    type=string
    default = "terra-ec2"
}
variable "root_instance_count" {
    type=number
    default = 1
}

variable "bucket_name" {
  type = string
  default = "kiran-terraform-demo-12345"
}