output "prefix" {
  value       = local.prefix
  description = "Name Prefix for every resources in the stack"
}

output "tags" {
  value       = merge(local.base_tags, var.extra_tags)
  description = "Merged tag map. Caller-supplied tags win over default tags."
}

output "is_production" {
  value       = lower(trimspace(var.environment)) == "prod"
  description = "Convenience flag for conditional hardening of production resources. Returns true if environment is 'prod', false otherwise."
}
