
terraform {
  cloud {
    organization = "lincy21_terraform"

    workspaces {
      name = "ec2-cli-dev"
    }
  }
}