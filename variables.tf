# variable "root_instance_type" {
#     type=string
#     default = "t2.micro"
# }

# variable "root_key_name" {
#     type=string
#     default = "K8s"
# }

# variable "root_ec2_name" {
#     type=string
#     default = "terra-ec2"
# }
# variable "root_instance_count" {
#     type=number
#     default = 1
# }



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
##################################################
# variable "root_bucket_name" {
#     description = "Type of instance to use"
#     type        = string
#     default = "shrini2-backend-bucket-versioned-sse-bucket"
 
     
# }