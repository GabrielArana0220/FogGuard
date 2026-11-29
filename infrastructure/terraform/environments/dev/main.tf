
module "networking" {
  source = "../../modules/networking"

  project_name = var.project_name
  environment  = var.environment
  admin_cidr   = var.admin_cidr
}
module "storage" {
  source = "../../modules/storage"

  bucket_name = "fogguard-data-238337501925-us-east-1"

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}


module "iam" {
  source = "../../modules/iam"

  name_prefix        = "${var.project_name}-${var.environment}"
  weather_bucket_arn = module.storage.weather_bucket_arn

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}


module "compute" {
  source = "../../modules/compute"

  project_name = var.project_name
  environment  = var.environment
  aws_region   = var.aws_region

  subnet_id = module.networking.public_subnet_id

  iot_security_group_id = module.networking.iot_security_group_id
  fog_security_group_id = module.networking.fog_security_group_id

  iot_instance_profile_name = module.iam.iot_instance_profile_name
  fog_instance_profile_name = module.iam.fog_instance_profile_name

  iot_instance_type = "t3.small"
  fog_instance_type = "t3.medium"

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

