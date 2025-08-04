output "input_bucket_name" {
  value = module.input_bucket.s3_bucket_arn
}
output "output_bucket_name" {
  value = module.output_bucket.s3_bucket_arn
}

# output "aws_iam_user" {
#   value = aws_iam_user.this.arn
# }

# output "aws_iam_access_key" {
#   value = aws_iam_access_key.this.id
# }

# output "aws_iam_secret_key" {
#   value     = aws_iam_access_key.this.secret
#   sensitive = true
# }


output "aws_vpc" {
  value = aws_vpc.this.arn
}


# output "aws_nat_gateway" {
#   value = aws_nat_gateway.this.public_ip
# }

# output "aws_vpc_endpoint" {
#   value = aws_vpc_endpoint.this.arn
# }

# output "peering_connection_peernet_id" {
#   value = aws_vpc_peering_connection.peer_peernet.id
# }

output "peering_connection_peernet_status" {
  value = aws_vpc_peering_connection.peer_peernet.accept_status
}

# output "peering_peernet-ex_connection_id" {
#   value = aws_vpc_peering_connection.peer_peernet-ex.id
# }

output "peering_connection_peernet-ex_status" {
  value = aws_vpc_peering_connection.peer_peernet-ex.accept_status
}
