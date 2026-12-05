
# AWS provider configuration
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# Create the Elastic Beanstalk application
resource "aws_elastic_beanstalk_application" "dashboard" {
  name        = "student-performance-dashboard"
  description = "Flask Student Performance Dashboard"
}

# Create the application hosting environment
resource "aws_elastic_beanstalk_environment" "dashboard" {
  name        = "student-dashboard-environment"
  application = aws_elastic_beanstalk_application.dashboard.name

  solution_stack_name = "64bit Amazon Linux 2023 v4.0.3 running Python 3.11"

  setting {
    namespace = "aws:elasticbeanstalk:environment"
    name      = "EnvironmentType"
    value     = "SingleInstance"
  }

  setting {
    namespace = "aws:autoscaling:launchconfiguration"
    name      = "InstanceType"
    value     = "t3.micro"
  }

  tags = {
    Project = "Student Performance Dashboard"
    Managed = "Terraform"
  }
}
