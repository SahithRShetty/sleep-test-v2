output "completed_ids" {
  description = "IDs of the time_sleep resources, useful as a dependency anchor (depends_on / implicit reference) to force other resources to wait for the delay to finish."
  value       = time_sleep.this[*].id
}

output "provisioner_ids" {
  description = "IDs of the null_resource provisioner instances, if enabled."
  value       = var.use_provisioner ? null_resource.this[*].id : []
}
