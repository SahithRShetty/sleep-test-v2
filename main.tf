locals {
  # Re-evaluated on every apply only when trigger_every_apply = true,
  # which forces the resources to be recreated/re-run each time.
  trigger_value = var.trigger_every_apply ? timestamp() : "static"
}

# --- Pure delay, no shell dependency, works on any OS/runner ---
resource "time_sleep" "this" {
  count = var.instance_count

  create_duration = var.duration

  triggers = {
    trigger = local.trigger_value
  }
}

# --- Optional: visible "work" during apply via local-exec ---
resource "null_resource" "this" {
  count = var.use_provisioner ? var.instance_count : 0

  triggers = {
    trigger = local.trigger_value
  }

  provisioner "local-exec" {
    command = <<-EOT
      echo "[slow-apply] instance ${count.index}: starting, sleeping for ${var.duration}"
      sleep ${var.duration}
      echo "[slow-apply] instance ${count.index}: done"
    EOT

    interpreter = ["/bin/sh", "-c"]
  }
}
