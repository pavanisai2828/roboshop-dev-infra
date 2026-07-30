resource "aws_ssm_parameter" "vpc_id" {
    name ="/${var.Project}/${var.Environment}/vpc_id"
    description = "created to store ${var.Project}-${var.Environment}-vpc ids"
    type="String"
    value =  module.vpc_test.vpc_id
    overwrite = true
    
}

resource "aws_ssm_parameter" "public_subnet_ids" {
    name ="/${var.Project}/${var.Environment}/public_subnets"
    description = "created to store ${var.Project}-${var.Environment}-public_subnets"
    type="String"
    value = join("," ,module.vpc_test.public_subnet_names)
    overwrite = true
    
}

resource "aws_ssm_parameter" "private_subnet_ids" {
    name ="/${var.Project}/${var.Environment}/private_subnets"
    description = "created to store ${var.Project}-${var.Environment}-private_subnets"
    type="String"
    value = join("," ,module.vpc_test.private_subnet_names)
    overwrite = true
    
}

resource "aws_ssm_parameter" "database_subnet_ids" {
    name ="/${var.Project}/${var.Environment}/database_subnets"
    description = "created to store ${var.Project}-${var.Environment}-database_subnets"
    type="String"
    value = join("," ,module.vpc_test.database_subnet_names)
    overwrite = true
    
}

