variable "instance_type" {
    type=string
}

variable "key_name" {
    type=string
}

variable "ec2_name" {
    type=string
    default = "my_ec2_terr"
}
variable "instance_count" {
    type=number
}