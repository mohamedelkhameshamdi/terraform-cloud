# Module `load-balancer`

Internet-facing Application Load Balancer, target group with health checks, HTTP listener (and optional HTTPS listener when certificate_arn is set).

## Inputs
`name_prefix`, `vpc_id`, `public_subnet_ids`, `alb_sg_id`, `target_port`, `health_check_path`, `certificate_arn`

## Outputs
`alb_dns_name`, `alb_arn`, `target_group_arn`

## Example
```hcl
module "load-balancer" {
  source = "../../modules/load-balancer"
  # see environments/dev/main.tf for a complete call
}
```
