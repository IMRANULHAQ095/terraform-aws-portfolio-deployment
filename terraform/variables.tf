variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "availability_zone" {
  default = "us-east-1d"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

variable "key_name" {
  description = "AWS key pair"
  type        = string
}

variable "domain_name" {
  description = "custom domain name"
  type        = string
}

variable "ami_id" {
  description = "AMI ID of instance"
  type        = string

}