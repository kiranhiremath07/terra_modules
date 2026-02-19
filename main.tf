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