variable "root_instance_type" {
  type = string
  default = "t2.micro"
}

variable "root_pem_key" {
  type = string
  default = "K8s"
}

variable "root_ec2_name" {
  type = string
  default = "my_ec2"
}

variable "root_instance_count" {
    type = number
    default = 2
  
}

variable "root_bucket_name" {
   type = string
  default = "my-bucket-kiran-12"
}
