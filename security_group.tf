#3.1: Security Group Creation (sgp_nimbus_alb_tab)
module "sgp_alb_tab" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "4.16.2"

  name        = "sgp-${var.service_name}-alb-tab"
  description = "sgp-${var.service_name}-alb-tab"
  vpc_id      = aws_vpc.this.id

  ingress_with_cidr_blocks = [
    {
      description = "alb from user"
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = var.ip_customer

    },
    {
      description = "alb from admin"
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = var.ip_admin_alb

    },
  ]
}


#3.1: Security Group Creation (sgp_additional_alb_tab_row_27)

module "sgp_additional_alb_tab" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "4.16.2"

  create_sg         = false
  security_group_id = module.sgp_alb_tab.security_group_id
  egress_with_source_security_group_id = [
    {
      description              = "alb to tab"
      rule                     = "http-80-tcp"
      source_security_group_id = module.sgp_tab.security_group_id
    },
  ]

  depends_on = [
    module.sgp_tab
  ]
}

#3.1: Security Group Creation (sgp_nimbus_tab)
module "sgp_tab" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "4.16.2"

  name        = "sgp-${var.service_name}-tab"
  description = "sgp-${var.service_name}-tab"
  vpc_id      = aws_vpc.this.id

  ingress_with_cidr_blocks = [
    {
      description = "tab from admin"
      from_port   = 3389
      to_port     = 3389
      protocol    = "tcp"
      cidr_blocks = var.ip_customer

    },
  ]

  egress_with_cidr_blocks = [
    {
      description = "tab to snow"
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = "0.0.0.0/0"
    },
  ]
}

# dependency of sgp--alb-tab will be added here with depends_on

module "sgp_additional_tab" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "4.16.2"

  create_sg         = false
  security_group_id = module.sgp_tab.security_group_id
  ingress_with_source_security_group_id = [
    {
      description              = "tab from alb"
      rule                     = "http-80-tcp"
      source_security_group_id = module.sgp_alb_tab.security_group_id
    },
  ]

  depends_on = [
    module.sgp_alb_tab
  ]
}

# dependency of redshift security group outbound rule will be added [Issue]

module "sgp_additional_tab_redshift" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "4.16.2"

  create_sg         = false
  security_group_id = module.sgp_tab.security_group_id
  egress_with_cidr_blocks = [
    {
      description = "tab to rst1"
      from_port   = 5439
      to_port     = 5439
      protocol    = "tcp"
      cidr_blocks = "${aws_redshift_cluster.this.cluster_nodes[0].private_ip_address}/32"
    },
  ]

  depends_on = [
    aws_redshift_cluster.this,
    module.sgp_rst,
    module.sgp_tab
  ]
}


module "sgp_mng" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "4.16.2"

  name        = "sgp-${var.service_name}-mng"
  description = "sgp-${var.service_name}-mng"
  vpc_id      = aws_vpc.this.id

  egress_with_cidr_blocks = [
    {
      description = "to add all"
      from_port   = -1
      to_port     = -1
      protocol    = -1
      cidr_blocks = "172.22.0.5/32"

    },
    {
      description = "to add all"
      from_port   = -1
      to_port     = -1
      protocol    = -1
      cidr_blocks = "172.22.0.156/32"

    },
    {
      description = "to lic1 rdp-lic"
      from_port   = 49152
      to_port     = 65535
      protocol    = "tcp"
      cidr_blocks = var.ip_client

    },
    {
      description = "to lic1 rdp-lic"
      from_port   = 135
      to_port     = 135
      protocol    = "tcp"
      cidr_blocks = var.ip_client
    },
    {
      description = "to lic1 rdp-lic"
      from_port   = 5985
      to_port     = 5985
      protocol    = "tcp"
      cidr_blocks = var.ip_client

    },
  ]
}

module "sgp_deploy" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "4.16.2"

  name        = "sgp-${var.service_name}-deploy"
  description = "sgp-${var.service_name}-deploy"
  vpc_id      = aws_vpc.this.id

  ingress_with_cidr_blocks = [
    {
      description = "all from peernet"
      from_port   = -1
      to_port     = -1
      protocol    = -1
      cidr_blocks = "172.22.0.0/16"

    },
    {
      description = "all from peernet-ex"
      from_port   = -1
      to_port     = -1
      protocol    = -1
      cidr_blocks = "172.29.0.0/23"

    },

  ]

  egress_with_cidr_blocks = [
    {
      description = "all to all"
      from_port   = -1
      to_port     = -1
      protocol    = -1
      cidr_blocks = "0.0.0.0/0"
    },
  ]
}


module "sgp_peernet-ex_deploy1" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "4.16.2"

  name        = "sgp-peernet-ex-deploy1"
  description = "sgp-peernet-ex-deploy1"
  vpc_id      = aws_vpc.this.id

  ingress_with_cidr_blocks = [
    {
      description = "all from ${var.service_name}"
      from_port   = -1
      to_port     = -1
      protocol    = -1
      cidr_blocks = var.ip_admin

    },
  ]
}

module "sgp_peernet_lic1" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "4.16.2"

  name        = "sgp-peernet-lic1"
  description = "sgp-peernet-lic1"
  vpc_id      = aws_vpc.this.id

  ingress_with_cidr_blocks = [
    {
      description = "lic from vpc ${var.service_name}"
      from_port   = 49152
      to_port     = 65535
      protocol    = "tcp"
      cidr_blocks = var.ip_admin

    },
    {
      description = "lic from vpc ${var.service_name}"
      from_port   = 135
      to_port     = 135
      protocol    = "tcp"
      cidr_blocks = var.ip_admin

    },
    {
      description = "lic from vpc ${var.service_name}"
      from_port   = 5985
      to_port     = 5985
      protocol    = "tcp"
      cidr_blocks = var.ip_admin

    },
  ]
}

module "sgp_peernet_ad1" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "4.16.2"

  name        = "sgp-peernet-ad1"
  description = "sgp-peernet-ad1"
  vpc_id      = aws_vpc.this.id

  ingress_with_cidr_blocks = [
    {
      description = "ad from vpc"
      from_port   = 445
      to_port     = 445
      protocol    = "udp"
      cidr_blocks = var.ip_admin

    },
    {
      description = "ad from vpc"
      from_port   = 138
      to_port     = 138
      protocol    = "udp"
      cidr_blocks = var.ip_admin

    },
    {
      description = "ad from vpc"
      from_port   = 389
      to_port     = 389
      protocol    = "udp"
      cidr_blocks = var.ip_admin

    },
    {
      description = "ad from vpc"
      from_port   = 53
      to_port     = 53
      protocol    = "udp"
      cidr_blocks = var.ip_admin

    },
    {
      description = "ad from vpc"
      from_port   = 389
      to_port     = 389
      protocol    = "tcp"
      cidr_blocks = var.ip_admin

    },
    {
      description = "ad from vpc"
      from_port   = 123
      to_port     = 123
      protocol    = "udp"
      cidr_blocks = var.ip_admin

    },
    {
      description = "ad from vpc"
      from_port   = 445
      to_port     = 445
      protocol    = "tcp"
      cidr_blocks = var.ip_admin


    },
    {
      description = "ad from vpc"
      from_port   = -1
      to_port     = -1
      protocol    = "icmp"
      cidr_blocks = var.ip_admin


    },
    {
      description = "ad from vpc"
      from_port   = 1024
      to_port     = 65535
      protocol    = "tcp"
      cidr_blocks = var.ip_admin


    },
    {
      description = "ad from vpc"
      from_port   = 88
      to_port     = 88
      protocol    = "tcp"
      cidr_blocks = var.ip_admin


    },
    {
      description = "ad from vpc"
      from_port   = 135
      to_port     = 135
      protocol    = "tcp"
      cidr_blocks = var.ip_admin


    },
    {
      description = "ad from vpc"
      from_port   = 53
      to_port     = 53
      protocol    = "tcp"
      cidr_blocks = var.ip_admin


    },
    {
      description = "ad from vpc"
      from_port   = 88
      to_port     = 88
      protocol    = "udp"
      cidr_blocks = var.ip_admin


    },
  ]
}

module "sgp_peernet_deploy1" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "4.16.2"

  name        = "sgp-peernet-deploy1"
  description = "sgp-peernet-deploy1"
  vpc_id      = aws_vpc.this.id

  ingress_with_cidr_blocks = [
    {
      description = "all from ${var.service_name}"
      from_port   = -1
      to_port     = -1
      protocol    = -1
      cidr_blocks = var.ip_admin


    },
  ]
}

#Redshift Security Group

module "sgp_rst" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "4.16.2"

  name        = "sgp-${var.service_name}-rst"
  description = "sgp-${var.service_name}-rst"
  vpc_id      = aws_vpc.this.id

  ingress_with_cidr_blocks = [
    {
      description = "rst from tab"
      from_port   = 5439
      to_port     = 5439
      protocol    = "tcp"
      cidr_blocks = "${aws_instance.this.private_ip}/32"

    },
  ]
}

module "sgp_rst_additional" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "4.16.2"

  create_sg         = false
  security_group_id = module.sgp_rst.security_group_id

  ingress_with_source_security_group_id = [
    {
      description              = "glue from rst"
      from_port                = 0
      to_port                  = 65535
      protocol                 = "tcp"
      source_security_group_id = module.sgp_rst.security_group_id
    },
  ]


  egress_with_source_security_group_id = [
    {
      description              = "glue to rst"
      from_port                = 0
      to_port                  = 65535
      protocol                 = "tcp"
      source_security_group_id = module.sgp_rst.security_group_id
    },
  ]

  depends_on = [
    module.sgp_rst
  ]
}

#resource level solution

resource "aws_security_group_rule" "sgp_rst_prefix" {
  security_group_id = module.sgp_rst.security_group_id

  description     = "glue to s3"
  type            = "egress"
  from_port       = 443
  to_port         = 443
  protocol        = "tcp"
  prefix_list_ids = [aws_vpc_endpoint.this.prefix_list_id]

}

