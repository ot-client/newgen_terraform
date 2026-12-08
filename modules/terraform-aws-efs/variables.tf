variable "tags" {
  description = "Common tags for all resources"
  type        = map(string)
  default     = {}
}

# ─── External Security Groups (centralized) ───────────────────────────────────

variable "external_security_group_ids" {
  description = "Map of SG logical key → SG ID, sourced from centralized security-groups state"
  type        = map(string)
  default     = {}
}

# ─── Subnet ID Resolution ─────────────────────────────────────────────────────

variable "subnet_ids" {
  description = "Map of subnet name to subnet ID for resolving mount target subnet names"
  type        = map(string)
  default     = {}
}

# ─── EFS Configs ──────────────────────────────────────────────────────────────

variable "efs_configs" {
  description = "Map of EFS file system configurations"
  type        = any
  default     = {}
}
