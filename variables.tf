variable "duration" {
  description = "How long apply should take, as a Go duration string (e.g. \"30s\", \"5m\", \"1h\")."
  type        = string

  validation {
    condition     = can(regex("^[0-9]+(ns|us|µs|ms|s|m|h)$", var.duration))
    error_message = "duration must be a valid Go duration string like \"30s\", \"5m\", or \"1h\"."
  }
}

variable "instance_count" {
  description = "Number of independent slow resources to create. With default parallelism they apply concurrently, so this mainly tests fan-out/fan-in behavior rather than multiplying total wall time."
  type        = number
  default     = 1
}

variable "use_provisioner" {
  description = "If true, additionally run a null_resource with a local-exec 'sleep' so you get visible shell output during apply (useful for testing log streaming/progress). Requires a Unix-like shell (sleep command) on the machine running terraform."
  type        = bool
  default     = false
}

variable "trigger_every_apply" {
  description = "If true, forces the sleep resources to run again on every apply (via a timestamp trigger) instead of only on first create."
  type        = bool
  default     = true
}
