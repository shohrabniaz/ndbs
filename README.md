# nimbus — analytics platform on AWS

End-to-end Terraform for a data analytics platform built on AWS managed services. Multi-tier VPC, Redshift + Snowflake as warehouses, Tableau for BI, AWS Backup for retention, with VPC peering for connecting into a downstream consumer network.

> Counterpart to [`terraform_project`](https://github.com/shohrabniaz/terraform_project) (web app stack). This one focuses on the data side.

## What's deployed

```mermaid
graph TB
  subgraph VPC[VPC - 3-tier]
    direction TB
    NAT[NAT subnet] --- DMZ[DMZ subnet] --- INT[Internal subnet]
  end

  subgraph Warehouses[Data warehouses]
    direction TB
    RS[Redshift cluster<br/>multi-node, encrypted]
    SF[Snowflake account<br/>via Terraform provider]
  end

  subgraph BI[Business intelligence]
    TS[Tableau Server<br/>Windows EC2]
  end

  subgraph PeerVPCs[Peered VPCs]
    P1[peernet]
    P2[peernet-ex]
  end

  VPC --> RS
  VPC --> TS
  TS --> RS
  TS --> SF
  S3[S3 buckets<br/>landing + curated] --> RS
  Backup[AWS Backup<br/>vault + plan] -. snapshots .- RS
  Backup -. snapshots .- TS
  VPC -.- P1
  VPC -.- P2
```

## Files

```
ndbs/
├── vpc.tf                VPC + 3 subnet tiers + IGW + NAT
├── route_table.tf        Route tables for NAT / DMZ / internal + VPC peering routes
├── security_group.tf     SGs for ALB-Tableau, Tableau, Redshift, etc.
├── data.tf               Data sources, current account ID, IAM-trust principals
├── iam.tf                Roles + policies for backup + cross-account access
├── s3.tf                 Landing + curated buckets, encryption, lifecycle rules
├── redshift.tf           Redshift cluster + parameter group + subnet group
├── snowflake.tf          Snowflake account/warehouse/role via Terraform provider
├── tableau.tf            Tableau Server EC2 + ALB + target group
├── backup.tf             AWS Backup vault + plan + selection
├── outputs.tf            Useful outputs (peering status, endpoints)
├── variables.tf          Top-level inputs
└── Scripts/
    └── userdata.ps1      Windows bootstrap for the Tableau host
```

## Why these choices

**Redshift AND Snowflake.** Realistic for a migration scenario — Redshift is where data lives today, Snowflake is where it's going. The Terraform shows both wired up so the cutover is a re-pointing of pipelines, not a re-build of infra.

**Tableau on EC2, not Tableau Online.** Some BI teams need on-host integrations (custom JDBC drivers, file shares, Windows AD auth). EC2 gives that escape hatch. The userdata script handles the join + service account creation.

**AWS Backup for everything, not per-service snapshots.** Single pane of glass for retention/compliance — one backup plan covers RDS, Redshift, EBS, and EFS. Compliance audits go faster when there's one report instead of three.

**VPC peering instead of Transit Gateway.** Two consumer VPCs only — peering is cheaper and simpler. Once you hit three or more peers the operational story flips and TGW wins.

## Region

`ap-northeast-1` (Tokyo). Pin to your region in `variables.tf`.

## How to run

```bash
# Prerequisites:
#   - AWS credentials (Terraform Cloud workspace or local env)
#   - Snowflake account credentials (set via TF_VAR_*)
#   - terraform 1.3.6+

terraform init
terraform plan
terraform apply
```

## Cleanup notes

This repo was tidied up to remove environment-specific identifiers, normalise peer-VPC naming, and redact a Tableau service-account credential that was previously sitting in a commented-out line of the userdata script (now `<REDACTED-PASSWORD>` — replace with a Secrets Manager fetch in real use).

## License

MIT
