#8.4: Amazon Redshift Cluster Creation
resource "aws_redshift_cluster" "this" {

  cluster_identifier = "rst-${var.service_name}-1a"

  database_name = var.service_name

  port = var.redshift_port

  master_username = "rstu_${var.service_name}_admin"

  master_password = var.redshift_master_password

  node_type = var.redshift_node_type

  cluster_type = var.redshift_cluster_type

  vpc_security_group_ids = ["${module.sgp_rst.security_group_id}"]

  enhanced_vpc_routing = false

  skip_final_snapshot = true

  availability_zone = var.availability_zone_list[0]

  cluster_subnet_group_name = aws_redshift_subnet_group.this.id

  iam_roles = ["${aws_iam_role.redshift.arn}"]

  publicly_accessible = false

  depends_on = [

    aws_vpc.this,

    aws_redshift_subnet_group.this,

    aws_iam_role.redshift

  ]

}
