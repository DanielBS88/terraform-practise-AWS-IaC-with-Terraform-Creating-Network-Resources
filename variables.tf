variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
}

variable "project_prefix" {
  description = "Prefix for resource naming"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "public_subnet_a_cidr" {
  description = "CIDR block for public subnet in availability zone A"
  type        = string
}

variable "public_subnet_b_cidr" {
  description = "CIDR block for public subnet in availability zone B"
  type        = string
}

variable "public_subnet_c_cidr" {
  description = "CIDR block for public subnet in availability zone C"
  type        = string
}

variable "availability_zone_a" {
  description = "Availability zone A for subnet placement"
  type        = string
}

variable "availability_zone_b" {
  description = "Availability zone B for subnet placement"
  type        = string
}

variable "availability_zone_c" {
  description = "Availability zone C for subnet placement"
  type        = string
}
