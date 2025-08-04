#1.1: VPC Creation
resource "aws_vpc" "this" {
  cidr_block       = "172.23.${var.cidr_value}.0/23"
  instance_tenancy = "default"

  tags = {
    Name = "vpc-${var.service_name}"
  }
}

resource "aws_subnet" "az1a" {
  count = 4

  vpc_id            = aws_vpc.this.id
  cidr_block        = "172.23.${var.cidr_value}.${count.index * 64}/26"
  availability_zone = var.availability_zone_list[0]

  tags = {
    Name = "sub-${var.service_name}-${var.az1a_subnet_list[count.index]}"
  }
}

resource "aws_subnet" "az1c" {
  count = 4

  vpc_id            = aws_vpc.this.id
  cidr_block        = "172.23.${var.cidr_value + 1}.${count.index * 64}/26"
  availability_zone = var.availability_zone_list[1]

  tags = {
    Name = "sub-${var.service_name}-${var.az1c_subnet_list[count.index]}"
  }
}


##1.2: Subnet Group Creation for Redshift

resource "aws_redshift_subnet_group" "this" {

  name = "sub-${var.service_name}-rst1a"

  description = "sub-${var.service_name}-rst1a"

  subnet_ids = ["${aws_subnet.az1a[1].id}"]

  # tags = {

  #   Name = "redshift-subnet-group"

  # }

}

#1.3: Internet Gateway Creation
resource "aws_internet_gateway" "this" {
  vpc_id = aws_vpc.this.id

  tags = {
    Name = "igw-${var.service_name}"
  }
}

#1.4: Elastic IP Creation
resource "aws_eip" "this" {
  tags = {
    Name = "gip-${var.service_name}-nat"
  }
}

#1.5: Nat Gateway Creation
resource "aws_nat_gateway" "this" {
  allocation_id = aws_eip.this.id
  subnet_id     = aws_subnet.az1a[2].id #as aws_subnet.az1a[2] has sub-nimbus-nat1a

  tags = {
    Name = "nat-${var.service_name}"
  }
}

#1.6: VPC Endpoint Creation
resource "aws_vpc_endpoint" "this" {
  vpc_id          = aws_vpc.this.id
  service_name    = "com.amazonaws.ap-northeast-1.s3"
  route_table_ids = ["${aws_route_table.rt_internal.id}"] #after creation of route table [string]

  tags = {
    Name = "vpce-${var.service_name}-s3"
  }
}

#1.7: VPC Peering Connection Creation

# Requester's side of the connection.
resource "aws_vpc_peering_connection" "peer_peernet" {
  vpc_id        = aws_vpc.this.id
  peer_vpc_id   = "vpc-0ae814253073c7f37"
  peer_owner_id = "328589114229"
  peer_region   = "ap-northeast-1"
  auto_accept   = false

  tags = {
    Side = "Requester"
    Name = "pair-peernet-nimbus"
  }
}

resource "aws_vpc_peering_connection" "peer_peernet-ex" {
  vpc_id        = aws_vpc.this.id
  peer_vpc_id   = "vpc-0d1929c1017ddd8dd"
  peer_owner_id = "328589114229"
  peer_region   = "ap-northeast-1"
  auto_accept   = false

  tags = {
    Side = "Requester"
    Name = "pair-peernet-ex-nimbus"
  }
}

# # Accepter's side of the connection.
# resource "aws_vpc_peering_connection_accepter" "peer_abrarvpc" {
#   provider                  = aws.peer
#   vpc_peering_connection_id = aws_vpc_peering_connection.peer.id
#   auto_accept               = true

#   tags = {
#     Side = "Accepter"
#   }
# }
