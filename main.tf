# module "create_ec2" {
#   source = "./Module/Ec2"
#   instance_type =var.root_instance_type
#   key_name =var.root_key_name
#   ec2_name =root_ec2_name
#   instance_count =root_instance_count

# }

# module "backend_s3" {
#   source = "./Module/s3"
#   bucket_name=var.bucket_name
# }

# module "create_ec2" {
#   source = "./Module/Ec2"

#   instance_type = var.root_instance_type
#   ec2_name      = var.root_ec2_name
#   pem_key       = var.root_pem_key
# }

# module "create_s3" {
#   source = "./Module/s3"

#   bucket_name = var.root_bucket_name
# }

############################################################
module "Kiran_Ec2_module" {
    source = "./Module/Ec2"
    instance_type=var.root_instance_type
    pem_key=var.root_pem_key
    ec2_name=var.root_ec2_name
    instance_count=var.root_instance_count
    }

module "Kiran_Ec2_module_s3" {
    source = "./Module/s3"
    bucket_name=var.root_bucket_name

    
    }