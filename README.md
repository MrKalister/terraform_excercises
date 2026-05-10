# Terraform Learning Exercises

## Prerequisites

1. **AWS credentials** — ensure they are configured (via `aws configure` or environment variables `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY`)

2. **Update `vars.tf`** in each exercise — replace:
   - `put_here_your_public_key` → your public SSH key
   - `your_ip/32` → your IP address (check with `curl ifconfig.me`)

## How to run

```bash
cd excercise_N/          # go to the exercise directory
terraform init           # initialize
terraform fmt            # format code
terraform validate         # validate configuration
terraform plan           # preview changes
terraform apply          # apply (confirm with yes)
terraform destroy        # destroy resources
```

Useful links:
* [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
* [AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)