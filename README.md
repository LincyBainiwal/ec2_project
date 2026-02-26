# EC2 Web Server Infrastructure

Deploy a public-facing Ubuntu web server on AWS EC2 using Terraform.

## 📋 Requirements

- **AMI**: Ubuntu 22.04 LTS
- **Instance Type**: t3.micro
- **Security Group**: Allow HTTP (port 80)
- **VPC**: Uses default VPC and subnet

## 🏗️ Project Structure

```
ec2-web-server/
├── modules/
│   └── ec2_web/
│       ├── main.tf       # EC2, Security Group, VPC resources
│       ├── variables.tf  # Input variables
│       └── outputs.tf    # Output values
└── envs/
    └── dev/
        ├── main.tf           # Dev environment configuration
        ├── backend.tf        # State management (local)
        └── terraform.tfvars  # Variable values
```

## 🚀 Quick Start

### 1. Prerequisites

- Install [Terraform](https://www.terraform.io/downloads) (>= 1.0)
- Configure AWS credentials:
  ```bash
  aws configure
  ```
  Or set environment variables:
  ```bash
  export AWS_ACCESS_KEY_ID="your-access-key"
  export AWS_SECRET_ACCESS_KEY="your-secret-key"
  export AWS_DEFAULT_REGION="us-east-1"
  ```

### 2. Initialize Terraform

```bash
cd envs/dev
terraform init
```

### 3. Validate Configuration

```bash
terraform validate
```

### 4. Plan Deployment

```bash
terraform plan
```

### 5. Deploy Infrastructure

```bash
terraform apply
```

Type `yes` when prompted to confirm.

### 6. Access Web Server

After deployment, Terraform will output the web server URL:
```
web_url = "http://XX.XX.XX.XX"
```

Open this URL in your browser to see the web server.

### 7. Destroy Infrastructure

When done testing:
```bash
terraform destroy
```

## 🧪 Testing Methods

### Local Testing (CLI)

1. **Syntax Check**:
   ```bash
   terraform fmt -check
   ```

2. **Validation**:
   ```bash
   terraform validate
   ```

3. **Dry Run**:
   ```bash
   terraform plan
   ```

4. **Deploy & Test**:
   ```bash
   terraform apply -auto-approve
   curl $(terraform output -raw web_url)
   ```

### Version Control Testing (VCS)

1. **Initialize Git**:
   ```bash
   git init
   git add .
   git commit -m "Initial EC2 web server infrastructure"
   ```

2. **Create .gitignore**:
   ```bash
   cat > .gitignore << EOF
   # Terraform
   .terraform/
   *.tfstate
   *.tfstate.*
   .terraform.lock.hcl
   
   # Sensitive
   *.tfvars
   !terraform.tfvars.example
   EOF
   ```

3. **Push to Remote**:
   ```bash
   git remote add origin <your-repo-url>
   git push -u origin main
   ```

### Automated Testing

Create a test script `test.sh`:

```bash
#!/bin/bash
set -e

echo "🔍 Testing Terraform Configuration..."

cd envs/dev

# Format check
echo "✓ Checking format..."
terraform fmt -check -recursive

# Validation
echo "✓ Validating configuration..."
terraform validate

# Plan
echo "✓ Running plan..."
terraform plan -out=tfplan

echo "✅ All tests passed!"
```

Run with:
```bash
chmod +x test.sh
./test.sh
```

## 📊 Outputs

- `instance_id`: EC2 instance ID
- `public_ip`: Public IP address
- `web_url`: Complete HTTP URL to access web server
- `security_group_id`: Security group ID

## 🔧 Customization

Edit `envs/dev/terraform.tfvars`:

```hcl
aws_region = "us-west-2"  # Change region
```

Or modify module call in `envs/dev/main.tf`:

```hcl
module "ec2_web" {
  source = "../../modules/ec2_web"

  project_name  = "my-web-server"
  instance_type = "t3.small"  # Upgrade instance
}
```

## 🔒 Security Notes

- Security group allows HTTP (80) from anywhere (0.0.0.0/0)
- SSH (22) is also open for management - restrict in production
- Uses default VPC - create dedicated VPC for production
- State file stored locally - use S3 backend for production

## 📝 What Gets Created

1. **Security Group**: Allows HTTP (80) and SSH (22) inbound
2. **EC2 Instance**: t3.micro Ubuntu server with Apache2
3. **Web Server**: Apache2 serving a simple HTML page

## 🐛 Troubleshooting

**Issue**: `Error: No valid credential sources found`
- **Solution**: Configure AWS credentials using `aws configure`

**Issue**: `Error: creating EC2 Instance: UnauthorizedOperation`
- **Solution**: Ensure IAM user has EC2 permissions

**Issue**: Web server not accessible
- **Solution**: Check security group rules and instance state

## 📚 Resources

- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [AWS EC2 Documentation](https://docs.aws.amazon.com/ec2/)
- [Ubuntu Cloud Images](https://cloud-images.ubuntu.com/)