provider "aws" {
  region = var.region
}

module "vpc" {
  source     = "./modules/vpc"
  cidr_block = var.cidr_block
  public_cb  = var.public_cb
  az         = var.az
}
module "ec2" {
  source        = "./modules/ec2-instances"
  ami           = var.ami
  instance_type = var.instance_type
  subnet_id     = module.vpc.public_subnet_id
  Name          = var.Name
}

module "s3" {
  source        = "./modules/s3-bucket"
  bucket_name   = var.bucket_name
  force_destroy = var.force_destroy
}