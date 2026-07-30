module "bastion_test" {
    source = "git::https://github.com/pavanisai2828/terraform_aws_bastion.git?ref=main"
    Project= var.Project
    Environment= var.Environment
    instance_type= var.instance_type
    bastion_tags={
    "need"="created in public subnet and it is created to login to all database and private severs"
  
}
}