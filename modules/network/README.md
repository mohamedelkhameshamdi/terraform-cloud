# Module `network`

VPC, 2 public / 2 private app / 2 private DB subnets over 2 AZs, Internet Gateway, one NAT Gateway (optional) with its Elastic IP, route tables and a free S3 gateway endpoint. DB subnets have no route to the Internet.

## Inputs
`name_prefix`, `vpc_cidr`, `azs`, `public_subnet_cidrs`, `app_subnet_cidrs`, `db_subnet_cidrs`, `enable_nat_gateway`

## Outputs
`vpc_id`, `vpc_cidr`, `public_subnet_ids`, `app_subnet_ids`, `db_subnet_ids`

## Example
```hcl
module "network" {
  source = "../../modules/network"
  # see environments/dev/main.tf for a complete call
}
```
