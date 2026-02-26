terraform {
  required_version = ">= 1.4.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
provider "aws" {
  region = "ap-south-1"
}

module "ec2_web_server" {
  source = "./modules/ec2_web"

  ami_id        = "ami-0f5ee92e2d63afc18"   # Ubuntu 22.04 – ap-south-1
  instance_type = "t3.micro"

  tags = {
    Name        = "lincy-ec2-web"
    Environment = "Dev"
  }
}

output "instance_id" {
  value = module.ec2_web_server.instance_id
}

output "public_ip" {
  value = module.ec2_web_server.public_ip
}