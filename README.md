# AWS EC2 Portfolio Deployment with Terraform and Route 53

## Live Demo
🌐 [https://imrandevops.xyz](https://imrandevops.xyz)

## Why I Built This
I am currently learning AWS and Terraform as a fresher looking for my first DevOps role. I wanted to go beyond just watching tutorials and actually build something real. This project helped me understand how Terraform resources connect with each other and how a website actually goes live on AWS.

## What This Project Does
Provisions an EC2 instance on AWS using Terraform, sets up a security group, attaches an Elastic IP, and connects a custom domain using Route 53 — all through code.

## Tech Stack
| Tool | Purpose |
|------|---------|
| Terraform | Infrastructure as Code |
| AWS EC2 | Hosting the website |
| AWS Route 53 | Custom domain and DNS |
| AWS Security Groups | Controlling HTTP/HTTPS/SSH access |
| AWS Elastic IP | Static IP for the EC2 instance |
| Amazon Linux | OS on EC2 |
| Apache (httpd) | Web server |

## Infrastructure Overview
![Architecture](architecture/architecture-diagram.jpg)

## Screenshots

### EC2 Instance Running
![EC2](screenshots/01-ec2-running.jpg)

### Route 53 DNS Records
![Route53](screenshots/02-route53-records.jpg)

### Security Group Rules
![Security Group](screenshots/03-security-group-rules.jpg)

### Live Website
![Website](screenshots/04-live-website.jpg)

### Terraform Apply Output
![Terraform Apply](screenshots/05-terraform-apply-output.jpg)

## One Thing That Tripped Me Up
By default Terraform was launching my EC2 instance in subnet-c but I needed it in subnet-d. Took me a while to figure out I had to explicitly pass the subnet_id in the aws_instance resource instead of letting AWS pick it automatically. Small thing but good lesson.

## How to Use This
1. Clone the repo
2. Go into the terraform folder
3. Copy the example vars file
cp terraform.tfvars.example terraform.tfvars
4. Fill in your own values
5. Run:
terraform init
terraform plan
terraform apply

## Note
The website source files are not included in this repo. This project focuses purely on the AWS infrastructure side using Terraform.

## Author
Imran Ul Haq
GitHub: [@IMRANULHAQ095](https://github.com/IMRANULHAQ095)
