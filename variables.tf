variable "input_s3" {
  type        = string
  description = "Controls if S3 bucket should be created"
  default     = "s3bkt-nimbus-ifdata"
}

variable "output_s3" {
  type        = string
  description = "Controls if S3 bucket should be created"
  default     = "s3bkt-nimbus-data"
}

variable "folder_name" {
  description = "The path to a file that will be read and uploaded as raw bytes for the object content."
  type        = string
  default     = null
}

variable "key" {
  description = "The name of the object once it is in the bucket."
  type        = string
  default     = ""
}

variable "service_name" {
  description = "The name of the object once it is in the bucket."
  type        = string
  default     = "nimbus"
}

variable "cidr_value" {
  description = "The Third portion of CIDR Block that needs to be assigned"
  type        = number
  default     = 8
}

variable "availability_zone_list" {
  description = "Availability zone list for sample(to be changed) VPC"
  type        = list(string)
  default     = ["ap-northeast-1a", "ap-northeast-1c"]
}

variable "az1a_subnet_list" {
  description = "Host ID list such as 172.23.8.{}/26"
  type        = list(string)
  default     = ["mng1a", "tab1a", "nat1a", "dmzie1a"]
}

variable "az1c_subnet_list" {
  description = "Host ID list such as 172.23.9.{}/26"
  type        = list(string)
  default     = ["mng1c", "tab1c", "nat1c", "dmzie1c"]
}

variable "ip_customer" {
  description = "(Global IP of customer Environment)IP address of our development environment"
  type        = string
  default     = "13.112.218.9/32"
}

variable "username" {
  type    = string
  default = "iamu-nimbus"
}

variable "ip_admin_alb" {
  description = "ALB admin IP from customer end"
  type        = string
  default     = "153.246.135.169/32"
}

variable "redshift_master_password" {
  description = "Redshift Database Master Password"
  type        = string

}

variable "redshift_node_type" {
  description = "Redshift Node type"
  type        = string
  default     = "dc2.large"
}

variable "redshift_cluster_type" {
  description = "Redshift Cluster type"
  type        = string
  default     = "single-node"
}

variable "redshift_port" {
  description = "Redshift port number"
  type        = number
  default     = 5439
}

variable "ip_admin" {
  description = "(Global IP of customer Environment)IP address of our development environment"
  type        = string
  default     = "172.23.8.0/23"
}

variable "ip_client" {
  description = "(Global IP of customer Environment)IP address of our development environment"
  type        = string
  default     = "172.22.0.6/32"
}

variable "snowflake_password_user_admin" {
  description = "Snowflake users default password"
  type        = string

}

variable "snowflake_password_user" {
  description = "Snowflake users default password"
  type        = string

}

variable "snowflake_username" {
  description = "Snowflake account username"
  type        = string
  default     = "BJITBSTRIAL2022"
}

variable "snowflake_account" {
  description = "Snowflake account identifier"
  type        = string
  default     = "nx84205.ap-northeast-1.aws"
}

variable "snowflake_password_login" {
  description = "Snowflake login password"
  type        = string

}

variable "ami_id" {
  description = "Client provided Ami"
  type        = string
  default     = "ami-073a61cdf77b0b102"
}

variable "instance" {
  description = "Instance type will be described"
  type        = string
  default     = "r5.2xlarge"
}

variable "snowflake_admin_user" {
  description = "Snowflake Admin User Name"
  type        = string
  default     = "snwu_nimbus_admin"
}

variable "snowflake_aws_user" {
  description = "Snowflake AWS User Name"
  type        = string
  default     = "snwu_nimbus"
}

variable "snowflake_warehouse_name" {
  description = "Snowflake Warehouse Name"
  type        = string
  default     = "snwwh_nimbus"
}

variable "snowflake_warehouse_size" {
  description = "Snowflake Warehouse Size"
  type        = string
  default     = "xsmall"
}

variable "snowflake_warehouse_auto_suspend" {
  description = "Snowflake Warehouse Size"
  type        = number
  default     = 300
}

variable "snowflake_network_policy_name" {
  description = "Snowflake Network Policy Name"
  type        = string
  default     = "np_access_from_tableau_nimbus"
}

variable "tableau_password" {
  description = "tableau Password for user"
  type        = string
}