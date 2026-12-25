# Nextop-Infra

## Terraform (Dev)

Copy `Environment/Dev/terraform.tfvars.example` to
`Environment/Dev/terraform.tfvars` and set a strong VM administrator password
before planning or applying. The real `terraform.tfvars` file is ignored by
Git; do not commit credentials.

The GitHub Actions workflow checks Terraform formatting, initializes the Dev
configuration without a backend, and validates it on pushes and pull requests.