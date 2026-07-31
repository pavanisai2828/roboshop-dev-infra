module "databases" {
    source = "git::https://github.com/pavanisai2828/terraform_roboshop_databases.git?ref=main"
    Project= "roboshop"
    Environment="dev"
    instance_type="t3.micro"
    database_tags={
        purpose="created all database instances in database subnet which is private"
    }
    mysql_root_password = var.mysql_root_password 


  
}
