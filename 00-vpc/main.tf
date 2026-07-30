module "vpc_test" {
    #source = "../terraform-aws-vpc"
    source = "git::https://github.com/pavanisai2828/terraform-aws-vpc.git?ref=main"
    Project = var.Project
    Environment = var.Environment
    igw_tags = {
      "created_by" = "Pavani"
    }

}