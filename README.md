🚀 AWS Infrastructure Provisioning Using Terraform

📌 Project Overview

This project demonstrates automated AWS infrastructure provisioning using Terraform (Infrastructure as Code).

The infrastructure includes a custom AWS VPC, two public subnets across different Availability Zones, EC2 instances, an Application Load Balancer, and an Amazon S3 bucket.

Two EC2 instances are automatically configured with Apache web servers using Bash user-data scripts. An Application Load Balancer distributes incoming HTTP traffic between the instances.

🏗️ Architecture

The project uses the following AWS architecture:

- AWS VPC
- Two Public Subnets
- Internet Gateway
- Route Table
- Security Group
- Two EC2 Instances
- Application Load Balancer (ALB)
- Target Group and Listener
- Amazon S3 Bucket

🛠️ Technologies Used

Technology| Purpose
Terraform| Infrastructure as Code
AWS| Cloud Infrastructure
VPC| Network Isolation
EC2| Virtual Servers
S3| Object Storage
Application Load Balancer| Traffic Distribution
Apache| Web Server
Bash| Server Automation
AWS Provider| Terraform-AWS Integration

⚙️ Infrastructure Components

1. Virtual Private Cloud (VPC)

- Created a custom VPC.
- Configured CIDR block: "10.0.0.0/16".

2. Public Subnets

Created two public subnets in different Availability Zones:

- "us-east-1a"
- "us-east-1b"

Subnet CIDR blocks:

- "10.0.1.0/24"
- "10.0.2.0/24"

3. Internet Gateway

Configured an Internet Gateway to provide internet connectivity to the public subnets.

4. Route Table

Configured a route table with an internet route ("0.0.0.0/0") and associated it with both public subnets.

5. EC2 Instances

- Provisioned two EC2 instances using Terraform.
- Configured both instances with the "t2.micro" instance type.
- Deployed them in separate Availability Zones.

6. Apache Web Server

Used Bash user-data scripts to automate server configuration.

The scripts:

- Update system packages.
- Install Apache.
- Retrieve the EC2 instance ID.
- Generate custom HTML pages.
- Start and enable the Apache service.

Each server displays its own instance ID.

7. Application Load Balancer

Configured an internet-facing Application Load Balancer.

Components:

- Target Group
- Target Group Attachments
- HTTP Listener (Port 80)
- Health Check

The ALB forwards incoming HTTP requests to the registered EC2 instances.

8. Amazon S3

Provisioned an Amazon S3 bucket using Terraform for object storage.

📂 Project Structure

Terraform-Project/
│
├── main.tf
├── provider.tf
├── variable.tf
├── userdata.sh
├── userdata1.sh
├── .gitignore
├── .terraform.lock.hcl
└── README.md

🚀 Deployment Steps

Prerequisites

- AWS Account
- Terraform installed
- AWS CLI installed
- AWS credentials configured

Step 1: Clone the Repository

git clone https://github.com/Sanjay17-Sky/Terraform-Project.git

Step 2: Navigate to the Project

cd Terraform-Project

Step 3: Initialize Terraform

terraform init

Step 4: Validate Configuration

terraform validate

Step 5: Format Terraform Files

terraform fmt

Step 6: Review Execution Plan

terraform plan

Step 7: Deploy Infrastructure

terraform apply

Review the proposed changes and type "yes" when prompted.

Step 8: Access the Application

After successful deployment, retrieve the Application Load Balancer DNS name:

terraform output loadbalancerdns

Open the DNS name in your browser using HTTP to access the web application.

📚 Key Learnings

Through this project, I gained practical experience in:

- Infrastructure as Code using Terraform.
- Automated AWS resource provisioning.
- VPC and subnet configuration.
- EC2 instance deployment.
- Application Load Balancer configuration.
- Target groups and health checks.
- Bash scripting for server automation.
- AWS networking fundamentals.
- Terraform initialization, validation, planning and deployment.

🔐 Security Considerations

- Restrict SSH access to trusted IP addresses.
- Apply least-privilege security group rules.
- Avoid exposing AWS credentials or sensitive files.
- Use appropriate access controls for AWS resources.

🧹 Cleanup

To avoid unnecessary AWS charges, destroy the infrastructure when it is no longer needed.

terraform destroy

Review the proposed changes before confirming.

🔮 Future Improvements

- Improve security group configurations.
- Integrate S3 with application deployment.
- Add monitoring using Amazon CloudWatch.
- Implement HTTPS using AWS Certificate Manager.
- Improve Terraform variable management.
- Explore automated infrastructure deployment through CI/CD.

👨‍💻 Author

Sanjay S.

BE Computer Science and Engineering

GitHub: "Sanjay17-Sky" (https://github.com/Sanjay17-Sky)

---

⭐ If you find this project useful, feel free to explore the repository.

Built as part of my Cloud Computing and DevOps learning journey.
