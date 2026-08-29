# Project 1 — Simple: your first local module

## Concept
A module is just **a directory containing `.tf` files**. The directory you run
`terraform apply` in is the *root module*; anything it calls is a *child module*.

There is no magic and no special syntax to "define" a module. You define inputs
(`variable`), resources, and outputs (`output`) — that's it.

## Layout
```
01-simple/
├── main.tf              <- root module: calls the child module twice
├── variables.tf
├── outputs.tf
├── providers.tf          <- provider CONFIG lives here (root only)
├── terraform.tfvars
└── modules/
    └── s3-bucket/       <- the child module
        ├── main.tf
        ├── variables.tf
        ├── outputs.tf
        └── providers.tf  <- provider REQUIREMENTS only (no `provider {}` block)
```

## Run it
```bash
# edit terraform.tfvars first — bucket names are globally unique
terraform init
terraform plan
terraform apply
terraform destroy
```

## The five things to take away
1. `source = "./modules/s3-bucket"` — a relative path, resolved from the file
   that contains the `module` block.
2. `variable` = input, `output` = return value. A child module's resources are
   **not** addressable from the parent (`module.data_bucket.aws_s3_bucket.this`
   is not valid) — only its outputs are.
3. Child modules **inherit the default provider** from the root. Never put a
   `provider {}` block in a reusable module: it makes the module impossible to
   use twice in different regions and blocks `terraform destroy` cleanly.
4. `terraform init` copies/links the module into `.terraform/modules/`. After
   changing a module's `source`, you must re-run `init`.
5. Address resources inside a child module as
   `module.data_bucket.aws_s3_bucket.this` in CLI commands like
   `terraform state list` / `terraform taint` — even though HCL can't see them.

## Try this
- Add a `bucket_key_enabled` variable and thread it through.
- Run `terraform state list` and read the addresses. Notice the `module.` prefix.
- Delete the `logs_bucket` block and plan. Notice Terraform destroys only that
  module's resources.
