# 🚀 AWS EC2 Custom Template with Secure Key Pair using Terraform

## 📌 Project Overview

This project demonstrates how to create a **reusable AWS infrastructure template** using Terraform that provisions:

* An **EC2 instance**
* A **custom SSH key pair (generated via Terraform)**
* Secure local storage of the `.pem` file for authentication

The goal is to follow **DevOps best practices** by automating infrastructure provisioning and ensuring secure access management.

---

## 🧠 Key Concepts Covered

* Infrastructure as Code (IaC)
* Terraform resource management
* SSH key pair generation
* Secure authentication to EC2
* Reusable and modular template design

---

## 🏗️ Architecture

```
Terraform
   │
   ├── Generates Private/Public Key
   │
   ├── Uploads Public Key → AWS EC2
   │
   ├── Stores Private Key → Local मशीन (.pem)
   │
   └── Launches EC2 Instance with Key Pair
```

---

## 📁 Project Structure

```
terraform-ec2-template/
│
├── main.tf
├── variables.tf
├── outputs.tf
├── provider.tf
├── terraform.tfvars
└── terraform-key.pem   # Generated after apply (DO NOT COMMIT)
```

---

## ⚙️ Terraform Configuration

### 🔹 Provider Configuration (`provider.tf`)

```hcl
provider "aws" {
  region = var.aws_region
}
```

---

### 🔹 Variables (`variables.tf`)

```hcl
variable "aws_region" {
  default = "ap-south-1"
}

variable "ami_id" {
  description = "AMI ID for EC2 instance"
}

variable "instance_type" {
  default = "t2.micro"
}
```

---

### 🔹 Key Pair Generation

```hcl
resource "tls_private_key" "my_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}
```

---

### 🔹 Register Key in AWS

```hcl
resource "aws_key_pair" "deployer" {
  key_name   = "terraform-key"
  public_key = tls_private_key.my_key.public_key_openssh
}
```

---

### 🔹 Save Private Key Locally

```hcl
resource "local_file" "private_key" {
  content  = tls_private_key.my_key.private_key_pem
  filename = "terraform-key.pem"
}
```

---

### 🔹 EC2 Instance Creation

```hcl
resource "aws_instance" "my_ec2" {
  ami           = var.ami_id
  instance_type = var.instance_type
  key_name      = aws_key_pair.deployer.key_name

  tags = {
    Name = "Terraform-EC2"
  }
}
```

---

### 🔹 Outputs (`outputs.tf`)

```hcl
output "public_ip" {
  value = aws_instance.my_ec2.public_ip
}
```

---

## 🚀 How to Run the Project

### ✅ Step 1: Initialize Terraform

```bash
terraform init
```

---

### ✅ Step 2: Validate Configuration

```bash
terraform validate
```

---

### ✅ Step 3: Plan Infrastructure

```bash
terraform plan
```

---

### ✅ Step 4: Apply Configuration

```bash
terraform apply
```

👉 Type `yes` when prompted

---

## 🔑 How Authentication Works

1. Terraform generates a **private & public key pair**
2. Public key is uploaded to AWS
3. Private key is stored locally as:

   ```
   terraform-key.pem
   ```
4. EC2 instance is launched with this key
5. You connect using SSH

---

## 💻 Connect to EC2 Instance

```bash
chmod 400 terraform-key.pem

ssh -i terraform-key.pem ec2-user@<PUBLIC_IP>
```

---

## ⚠️ Security Best Practices

* ❌ Never upload `.pem` files to GitHub
* ❌ Do not share private keys
* ✅ Add `.pem` to `.gitignore`
* ✅ Restrict permissions using:

  ```bash
  chmod 400 terraform-key.pem
  ```

---

## 🔥 Common Issues & Fixes

### ❌ `.pem file not found`

✔ Ensure `local_file` resource is defined

---

### ❌ Cannot SSH into EC2

✔ Check:

* Security Group allows port 22
* Correct username (`ec2-user`, `ubuntu`, etc.)
* Correct `.pem` permissions

---

### ❌ Lost `.pem` file

🚫 Cannot recover
✔ Destroy and recreate infrastructure

---

## 🧩 Future Improvements

* Use **Remote Backend (S3 + DynamoDB)**
* Replace SSH with **AWS Systems Manager (SSM)**
* Convert into **Terraform Modules**
* Add **CI/CD pipeline integration**

---

## 💡 Learning Outcome

By completing this project, you will:

* Understand how Terraform manages infrastructure
* Learn secure key handling in AWS
* Gain hands-on experience in real DevOps workflows
* Build a **portfolio-ready infrastructure project**

---

## 📌 Conclusion

This project provides a **production-relevant foundation** for managing AWS infrastructure using Terraform while maintaining secure access practices. It is highly suitable for DevOps beginners aiming to build real-world skills.

---

## 📬 Contact

**Upendra Verma**
📧 [devopsupendra23@gmail.com](mailto:devopsupendra23@gmail.com)
📱 6261406934

---
