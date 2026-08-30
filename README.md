# 🚀 Terraform EC2 Nginx Automation

Automated AWS infrastructure provisioning using **Terraform** — spins up an EC2 instance, configures networking and security, and installs & starts **Nginx** automatically at boot, with zero manual SSH configuration required.
---

## 📖 Overview

This project provisions a fully working web server on AWS from scratch using Infrastructure as Code. On launch, the EC2 instance automatically:

- Updates system packages
- Installs and starts Nginx
- Enables Nginx to persist across reboots
- Serves a custom landing page — no manual login or setup needed

Everything — networking, security rules, compute, and bootstrap configuration — is defined declaratively in Terraform.

---

## 🏗️ Architecture

```
                 ┌─────────────────────────┐
                 │        AWS VPC          │
                 │      (Default VPC)      │
                 │                          │
                 │  ┌────────────────────┐  │
   Internet ─────┼─▶│  Security Group    │  │
   (0.0.0.0/0)    │  │  22 / 80 / 8000    │  │
                 │  └─────────┬──────────┘  │
                 │            │             │
                 │  ┌─────────▼──────────┐  │
                 │  │   EC2 Instance     │  │
                 │  │   (Ubuntu)         │  │
                 │  │                    │  │
                 │  │  user_data →       │  │
                 │  │  installs nginx    │  │
                 │  └────────────────────┘  │
                 └─────────────────────────┘
```

---

## ✨ Features

- **Zero-touch provisioning** — Nginx installs and starts automatically via a `user_data` bootstrap script, no manual SSH steps required
- **Multi-instance support** — uses `for_each` to spin up multiple EC2 instances of different types (t2.micro / t2.medium) from a single resource block
- **Custom security group** — purpose-built ingress rules for SSH (22), HTTP (80), and a custom app port (8000)
- **Dynamic outputs** — public IP, public DNS, and private IP are automatically surfaced after every apply
- **Custom root volume configuration** — gp3 storage with configurable size via variables

---

## 📁 Project Structure

```
Terraform-files-code/
├── ec2.tf              # EC2 instance + security group resources
├── nginx.sh            # Bootstrap script — installs & starts nginx
├── output.tf           # Outputs: public IP, public DNS, private IP
├── provider.tf         # AWS provider configuration
├── variables.tf         # Input variables (instance type, AMI, root size, etc.)
├── terraform.tf         # Terraform + provider version constraints
├── terra-key-ec2.pub    # SSH public key (private key is git-ignored)
└── .gitignore
```

---

## ⚙️ Prerequisites

- [Terraform](https://developer.hashicorp.com/terraform/downloads) `>= 1.x`
- An AWS account with configured credentials (`aws configure`)
- An existing EC2 key pair (or generate one — see below)

---

## 🚀 Usage

**1. Clone the repository**
```bash
git clone https://github.com/<your-username>/<your-repo>.git
cd <your-repo>
```

**2. Initialize Terraform**
```bash
terraform init
```

**3. Review the execution plan**
```bash
terraform plan
```

**4. Apply the configuration**
```bash
terraform apply -auto-approve
```

**5. Grab your instance's public IP**
```bash
terraform output ec2_public_ip
```

**6. Visit your server**
```
http://<public-ip>
```
> ⚠️ Use `http://`, not `https://` — Nginx here is only configured to listen on port 80.

**7. Tear it down when you're done**
```bash
terraform destroy -auto-approve
```

---

## 🔐 Security Notes

- The private SSH key (`terra-key-ec2`) is excluded from version control via `.gitignore` — **never commit private keys**
- `terraform.tfstate` is also git-ignored, as it can contain sensitive resource metadata
- Security group currently allows `0.0.0.0/0` on ports 22/80/8000 for learning purposes — restrict this to your own IP for any real-world use

---

## 🧠 Key Learnings

This project was built as a hands-on exercise in:
- Writing reusable Terraform configuration with variables and `for_each`
- Automating server configuration with `user_data`
- Debugging real AWS networking issues (security groups, VPC association, HTTP vs HTTPS behavior)
- Safe Git practices for Infrastructure-as-Code repositories

---

## 👤 Author

**Aditi**
DevOps & Platform Operations Engineer

---

## 📜 License

This project is open-sourced for learning purposes. Feel free to fork and adapt it.
