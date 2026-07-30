output "test_vpc_id" {
    value = module.vpc_test.vpc_id
  
}

output "public_subnet_names" {
    value = module.vpc_test.public_subnet_names
  
}

output "private_subnet_names" {
    value = module.vpc_test.private_subnet_names
  
}

output "database_subnet_names" {
    value = module.vpc_test.database_subnet_names
  
}