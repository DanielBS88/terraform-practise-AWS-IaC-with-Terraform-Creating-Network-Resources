AWS IaC with Terraform: Creating Network Resources
Lab Description
The objective of this lab is to create a foundational network stack for your virtual infrastructure in AWS using Terraform. This involves setting up a customized Virtual Private Cloud (VPC), internet gateway, public subnets in multiple availability zones, and a routing table to manage the traffic flow.

Prerequisites
Study these short instructions carefully. This will allow you to perform your tasks more efficiently and avoid unnecessary mistakes.

Start Task
Before starting the task, we recommend reading the full task description. This will help you avoid issues related to workspace or credential expiration.
Enter all input parameters and click the Start Task button.

After pressing the Start Task button, within a few minutes, you will see generated parameters in the task description.

Instructions
Download Terraform
Install Terraform and install it on your local computer.

Configure the AWS Provider
AWS Provider Documentation

Develop Terraform Configuration
Use the details and requirements provided in your task. Validate the results. Note that your temporary AWS account will automatically be cleaned after expiration.

Push Code to Your Repository
Once you've developed the Terraform configuration, push the code to your repository.

Proceed to Verification
Follow the instructions for verification once the code has been pushed.


Common Task Requirements
Do not define the backend in the configuration; Terraform will use the local backend by default.
Avoid the usage of the local-exec provisioner.
The use of the prevent_destroy lifecycle attribute is prohibited.
Use versions.tf to define the required versions of Terraform and its providers.
Define the Terraform required_version as >= 1.5.7.
All variables must include valid descriptions and type definitions, and they should only be defined in variables.tf.
Resource names provided in tasks should be defined via variables or generated dynamically/concatenated (e.g., in locals using Terraform functions). Avoid hardcoding in resource definitions or using the default property for variables.
Configure all non-sensitive input parameter values in terraform.tfvars.
Outputs must include valid descriptions and should only be defined in outputs.tf.
Ensure TF configuration is clean and correctly formatted. Use the terraform fmt command to rewrite Terraform configuration files into canonical format and style.
Check Results
Once you've completed the tasks, enter your repository HTTPS URL alongside a Personal Access Token in the Repository URL with Deploy Token field. If applicable, provide additional input parameters. Then click the Verification button.

During verification, your work will be automatically evaluated, and the final score will be provided. A score of 100% indicates that all checks were successful. For any failed checks, feedback will be provided for improvement.

IMPORTANT!

Note: All previously created infrastructure will be redeployed from scratch during each new verification. This process may take time, so please be patient.
After starting the task, you will have 2.5 hours to complete verification. If verification is not completed within this time frame, all existing infrastructure will be destroyed, and you will need to restart the task.

Task Resources
AWS VPC (Virual Private Cloud) - logically isolated network in the AWS cloud that allows you to define and manage your own virtual network environment.
Public Subnets - subnets within a VPC that have access to the internet, typically through an Internet Gateway.
Internet Gateway - highly available, horizontally scaled component that provides internet access to resources in public subnets.
Routing Table - defines rules for directing network traffic within a VPC, including communication between subnets and external networks.
AWS Region us-east-1 - distinct geographic area containing multiple Availability Zones where AWS resources can be deployed.

Objectives
Create files main.tf, variables.tf, vpc.tf
In file main.tf define backend settings and provider
Use file variables.tf to create variables that will be used inside your vpc.tf
Create a VPC named cmtr-k5vl9gpq-01-vpc with a CIDR block of 10.10.0.0/16 in vpc.tf
Set up three public subnets within the VPC, each in a different availability zone in vpc.tf:
- cmtr-k5vl9gpq-01-subnet-public-a in AZ us-east-1a with CIDR 10.10.1.0/24
- cmtr-k5vl9gpq-01-subnet-public-b in AZ us-east-1b with CIDR 10.10.3.0/24
- cmtr-k5vl9gpq-01-subnet-public-c in AZ us-east-1c with CIDR 10.10.5.0/24
Create an Internet Gateway (cmtr-k5vl9gpq-01-igw) and attach it to the VPC in vpc.tf
Configure a routing table (cmtr-k5vl9gpq-01-rt) to associate the Internet Gateway with the public subnets, enabling outbound internet traffic from these subnets in vpc.tf
Init configuration and backend using terraform init command
Check code formatting using terraform fmt command
Validate your code with terraform validate command
Run terraform plan and check list of resources that should be created
Deploy all configurations using terraform apply and ensure all components are interconnected correctly.

Task Verification
Use the AWS VPC console to check the setup and configuration of the VPC, subnets, internet gateway, and routing table.
Verify that each subnet is correctly associated with the routing table and that the internet gateway is operational.
