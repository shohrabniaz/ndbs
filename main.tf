terraform {
  required_version = ">= 1.3.6"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.45.0"
    }
    snowflake = {
      source  = "Snowflake-Labs/snowflake"
      version = "~>0.54.0"
    }
  }
}
provider "aws" {
}

provider "snowflake" {
  username = var.snowflake_username
  account  = var.snowflake_account
  password = var.snowflake_password_login
  role     = "ACCOUNTADMIN"
}
