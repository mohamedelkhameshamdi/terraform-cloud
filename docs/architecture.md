# Architecture

```mermaid
flowchart TB
  Users[Internet users] --> ALB
  GH[GitHub Actions] -->|temporary AWS credentials| AWS[AWS Learner Lab]
  GH -->|Terraform state| State[(S3 state bucket)]

  subgraph VPC["VPC 10.20.0.0/16 - us-east-1 - 2 AZ"]
    IGW[Internet Gateway]
    subgraph Public["Public subnets A and B"]
      ALB[Application Load Balancer<br/>HTTP 80 / optional HTTPS 443]
      NAT[NAT Gateway + EIP]
    end
    subgraph App["Private app subnets A and B"]
      ASG[Auto Scaling Group<br/>Amazon Linux 2023 / IMDSv2]
    end
    subgraph DB["Isolated DB subnets A and B"]
      RDS[(Encrypted private MySQL 8.0 RDS)]
    end
    S3EP[S3 Gateway Endpoint]
    ALB -->|target group, HTTP 80| ASG
    ASG -->|3306 only from app SG| RDS
    ASG -->|outbound package traffic| NAT --> IGW
    IGW --> ALB
  end
  ASG --> S3EP --> Assets[(Manually created S3 assets bucket)]
```

## Subnets and routing

The VPC uses `10.20.0.0/16` in two AZs. Public subnets are `10.20.1.0/24` and
`10.20.2.0/24`; private app subnets are `10.20.11.0/24` and `10.20.12.0/24`; isolated
DB subnets are `10.20.21.0/24` and `10.20.22.0/24`. The public route table uses the
Internet Gateway. App subnets use one NAT Gateway and its Terraform-created EIP. DB
subnets use a separate route table with no internet route. An S3 gateway endpoint is
associated with the app route table.

## Security choices

- ALB security group allows inbound HTTP/HTTPS only from the internet; app security
  group allows the web port only from the ALB security group; DB security group allows
  MySQL 3306 only from the app security group. No SSH rule or key pair is configured.
- The ASG uses private app subnets, an existing `LabInstanceProfile`, IMDSv2-only
  metadata, and encrypted gp3 root volumes.
- RDS is encrypted, non-public, and reachable only through its private DB subnet group.
  Its password is an explicit sensitive Terraform variable supplied at runtime.
- The manually provisioned S3 assets bucket is configured for versioning, AES256
  encryption, public-access blocking, lifecycle expiry, and TLS-only access. Terraform
  does not manage `aws_s3_bucket` because the Learner Lab SCP denies the object-lock
  configuration read used when refreshing that resource.
- CI uses short-lived Learner Lab credentials stored as GitHub repository secrets,
  rather than OIDC/IAM role creation. State is encrypted and uses S3 lockfiles.

## Costly resources and lab constraints

| Resource | Cost / constraint |
|---|---|
| NAT Gateway and EIP | Hourly and data processing charges; one gateway limits cost |
| Application Load Balancer | Hourly and LCU charges; public IPv4 address charges apply |
| EC2 Auto Scaling Group | At least two instances; dev/test maximum four |
| RDS MySQL | Instance/storage charges; prod Multi-AZ costs more |
| Public IPv4 | Hourly charges for public addresses, including ALB/NAT addresses |
| S3 | Storage, request, lifecycle, and data transfer costs; bucket creation is manual |

Check Learner Lab service quotas and AWS pricing before deployment. Review actual
estimates in the AWS Pricing Calculator for the project report and destroy demo
resources when no longer needed.
