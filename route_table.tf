#2.1: Route Table Creation (rt_nimbus_nat)
resource "aws_route_table" "rt_nat" {
  vpc_id = aws_vpc.this.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.this.id
  }

  tags = {
    Name = "rt-${var.service_name}-nat"
  }
}

#2.1: Route Table Creation (rt_nimbus_dmzie)
resource "aws_route_table" "rt_dmzie" {
  vpc_id = aws_vpc.this.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.this.id
  }

  tags = {
    Name = "rt-${var.service_name}-dmzie"
  }
}

#2.1: Route Table Creation (rt_nimbus_internal)
resource "aws_route_table" "rt_internal" {
  vpc_id = aws_vpc.this.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.this.id
  }

  route {
    cidr_block                = "172.29.0.0/23"
    vpc_peering_connection_id = aws_vpc_peering_connection.peer_peernet-ex.id
  }

  route {
    cidr_block                = "172.22.0.0/16"
    vpc_peering_connection_id = aws_vpc_peering_connection.peer_peernet.id
  }


  tags = {
    Name = "rt-${var.service_name}-internal"
  }
}

#2.1: Subnet Creation (rt_nat_route1a)
resource "aws_route_table_association" "rt_nat_route1a" {
  subnet_id      = aws_subnet.az1a[2].id
  route_table_id = aws_route_table.rt_nat.id
}

#2.1: Subnet Creation (rt_nat_route1c)
resource "aws_route_table_association" "rt_nat_route1c" {
  subnet_id      = aws_subnet.az1c[2].id
  route_table_id = aws_route_table.rt_nat.id
}

#2.1: Subnet Creation (rt_dmzie1a)
resource "aws_route_table_association" "rt_dmzie1a" {
  subnet_id      = aws_subnet.az1a[3].id
  route_table_id = aws_route_table.rt_dmzie.id
}

#2.1: Subnet Creation (rt_dmzie1c)
resource "aws_route_table_association" "rt_dmzie1c" {
  subnet_id      = aws_subnet.az1c[3].id
  route_table_id = aws_route_table.rt_dmzie.id
}

#2.1: Subnet Creation (rt_mng1a)
resource "aws_route_table_association" "rt_mng1a" {
  subnet_id      = aws_subnet.az1a[0].id
  route_table_id = aws_route_table.rt_internal.id
}

#2.1: Subnet Creation (rt_mng1c)
resource "aws_route_table_association" "rt_mng1c" {
  subnet_id      = aws_subnet.az1c[0].id
  route_table_id = aws_route_table.rt_internal.id
}

#2.1: Subnet Creation (rt_tab1a)
resource "aws_route_table_association" "rt_tab1a" {
  subnet_id      = aws_subnet.az1a[1].id
  route_table_id = aws_route_table.rt_internal.id
}

#2.1: Subnet Creation (rt_internal_tab1c)
resource "aws_route_table_association" "rt_internal_tab1c" {
  subnet_id      = aws_subnet.az1c[1].id
  route_table_id = aws_route_table.rt_internal.id
}
