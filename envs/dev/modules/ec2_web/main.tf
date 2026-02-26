resource "aws_instance" "web" {
  ami           = var.ami_id
  instance_type = var.instance_type

  # Security group creation is blocked by IAM policy
  # Default VPC default security group will be used automatically

  tags = var.tags
}