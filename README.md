Markdown
# WordPress Cloud Deployment & Migration on AWS

A production-ready infrastructure project demonstrating how to provision cloud resources using **Terraform**, containerize **WordPress and MySQL** using **Docker & Docker Compose**, and seamlessly migrate websites to high-performance cloud environments.

## 🚀 Architecture Overview
* **Cloud Provider:** AWS (Amazon Web Services)
* **Infrastructure as Code (IaC):** Terraform (`main.tf`)
* **Compute:** AWS EC2 (`t3.small` running Ubuntu 22.04 LTS)
* **Containerization:** Docker & Docker Compose (Multi-container architecture with `wp_site` and `wp_mysql`)
* **Networking & Security:** Custom AWS Security Groups allowing HTTP (Port 80) and SSH (Port 22) traffic.

---

## 📁 Repository Structure
```text
├── .github/
│   └── workflows/        # CI/CD pipelines and syntax checks
├── main.tf               # Terraform configuration for AWS infrastructure
└── README.md             # Project documentation
🛠️ Quick Start & Deployment Guide
1. Provision Infrastructure with Terraform
Initialize and apply the Terraform configuration to spin up your AWS EC2 instance and security groups:

Bash
terraform init
terraform apply
2. Connect to the EC2 Instance
SSH into your provisioned server using your .pem key pair:

Bash
ssh -i "Your-Key-Name.pem" ubuntu@<YOUR_INSTANCE_PUBLIC_IP>
3. Run WordPress & MySQL via Docker Compose
Create a docker-compose.yml file on your server with the following configuration:

YAML
services:
  db:
    image: mysql:8.0
    container_name: wp_mysql
    restart: always
    environment:
      MYSQL_ROOT_PASSWORD: secure_root_password
      MYSQL_DATABASE: wordpress_db
      MYSQL_USER: wp_user
      MYSQL_PASSWORD: secure_password
    volumes:
      - db_data:/var/lib/mysql

  wordpress:
    image: wordpress:latest
    container_name: wp_site
    restart: always
    ports:
      - "80:80"
    environment:
      WORDPRESS_DB_HOST: db:3306
      WORDPRESS_DB_NAME: wordpress_db
      WORDPRESS_DB_USER: wp_user
      WORDPRESS_DB_PASSWORD: secure_password
    volumes:
      - wp_data:/var/www/html

volumes:
  db_data:
  wp_data:
Start the containers in detached mode:

Bash
docker compose up -d
🔄 Migration Process
Export your existing WordPress site using migration tools (e.g., All-in-One WP Migration) or manual DB dumps and wp-content file transfers.

Access the fresh WordPress installation via your EC2 instance's Public IP.

Import your database and media files to achieve a zero-downtime, fully functioning production migration.

👤 Author
Md Shehab Kazi

Lead Architect at ZNG Solutions
