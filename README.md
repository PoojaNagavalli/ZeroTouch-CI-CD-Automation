# 🚀 Terraform - ZeroTouch CI/CD Automation Platform

## 📌 Overview

This Terraform module provisions AWS infrastructure for a Zero-Touch CI/CD platform.

The setup creates dedicated EC2 instances for:

* Jenkins (Continuous Integration Server)
* Nexus (Artifact Repository)
* Tomcat (Application Deployment Server)

This infrastructure serves as the foundation for automating CI/CD workflows.

---

## 🏗️ Architecture

* AWS EC2 instances (separate servers for each component)
* Reuse of existing Security Group
* Configurable instance types
* Dynamic AMI selection using data sources

---

## 📂 Project Structure

| File             | Description                                    |
| ---------------- | ---------------------------------------------- |
| main.tf          | Defines EC2 instances (Jenkins, Nexus, Tomcat) |
| variables.tf     | Input variables                                |
| terraform.tfvars | Variable values (excluded from Git)            |
| provider.tf      | AWS provider configuration                     |
| output.tf        | Outputs (public IPs of instances)              |

---

## ⚙️ Prerequisites

* AWS Account
* AWS CLI configured (`aws configure`)
* Terraform installed

---

## 🔑 Setup & Usage

### 1. Configure AWS

```bash
aws configure
```

### 2. Initialize Terraform

```bash
terraform init
```

### 3. Validate Configuration

```bash
terraform validate
```

### 4. Preview Infrastructure

```bash
terraform plan
```

### 5. Create Infrastructure

```bash
terraform apply
```

---

## 📥 Input Variables

| Variable      | Description               | Example           |
| ------------- | ------------------------- | ----------------- |
| region        | AWS region                | us-east-1         |
| instance_type | Default EC2 instance type | t3.micro          |
| key_name      | SSH key pair name         | <key--pair>       |
| sg_name       | Security group name       | <you sg group>    |

---

## 📤 Outputs

After successful deployment, Terraform provides:

* Jenkins Server Public IP
* Nexus Server Public IP
* Tomcat Server Public IP

---

## 🔐 Security Notes

* `.tfstate` files are excluded from version control
* `terraform.tfvars` is not committed (may contain sensitive data)
* Existing security group is used for controlled access

---

## 🔄 Workflow (Next Steps)

After provisioning infrastructure using Terraform:

1. Install required software on each server:

   * Jenkins on Jenkins instance
   * Nexus on Nexus instance
   * Tomcat on Tomcat instance

2. Configure Jenkins:

   * Plugin installation via automation
   * Global tool configuration
   * Credentials setup

3. Set up CI/CD pipeline:

   * Create Jenkins pipeline
   * Automate using Groovy scripts

---

## 👨‍💻 Author

Pooja Nagavalli - DevOps Project
