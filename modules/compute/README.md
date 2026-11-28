# Module `compute`

Launch Template (AL2023, IMDSv2, encrypted EBS, nginx demo page), Auto Scaling Group across the private app subnets with ELB health checks, and a CPU target-tracking policy.

## Inputs
`name_prefix`, `environment`, `instance_type`, `min_size`, `max_size`, `desired_capacity`, `subnet_ids`, `app_sg_id`, `instance_profile_name`, `target_group_arn`, `cpu_target_percent`

## Outputs
`asg_name`, `launch_template_id`

## Example
```hcl
module "compute" {
  source = "../../modules/compute"
  # see environments/dev/main.tf for a complete call
}
```
