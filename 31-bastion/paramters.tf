resource "aws_ssm_parameter" "bastion_my_public_ip_id" {
    name ="/${var.Project}/${var.Environment}/bastion_my_public_ip_id"
    description = "created to store ${var.Project}-${var.Environment}-bastion_my_public_ip_id"
    type="String"
    value =  module.bastion_test.bastion_my_public_ip
    overwrite = true
}

resource "aws_ssm_parameter" "bastion_my_private_ip_id" {
    name ="/${var.Project}/${var.Environment}/bastion_my_private_ip_id"
    description = "created to store ${var.Project}-${var.Environment}-bastion_my_private_ip_id"
    type="String"
    value =   module.bastion_test.bastion_my_public_ip
    overwrite = true
}