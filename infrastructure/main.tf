module "networking" {
  source = "./networking"

  vpc_cidr = var.vpc_cidr
}

module "rds" {
  source = "./rds"

  vpc_id            = module.networking.vpc_id
  private_subnet_id = module.networking.private_subnet_id
  db_username       = var.db_username
  db_password       = var.db_password
}

module "s3" {
  source = "./s3"

  project_name = var.project_name
}

module "iam" {
  source = "./iam"

  s3_bucket_arn = module.s3.geojson_bucket_arn
}

module "lambda" {
  source = "./lambda"

  s3_bucket_name   = module.s3.geojson_bucket_name
  db_endpoint      = module.rds.db_endpoint
  db_username      = var.db_username
  db_password      = var.db_password
  lambda_role_arn  = module.iam.lambda_role_arn
}

module "ecr" {
  source       = "./ecr"
  project_name = var.project_name
}
