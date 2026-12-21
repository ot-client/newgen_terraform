variable "engine" {
  description = "Database engine (aurora-postgresql or sqlserver-*)"
  type        = string
}

variable "engine_version" {
  description = "Engine version"
  type        = string
  default     = ""
}

variable "cluster_identifier" {
  description = "RDS cluster identifier"
  type        = string
}

variable "vpc_id" {
  type = string
}

variable "db_subnet_group_name" {
  type = string
}

variable "vpc_security_group_ids" {
  description = "List of security group IDs attached to the RDS cluster"
  type        = list(string)
}

variable "port" {
  description = "Database port"
  type        = number
}

variable "master_username" {
  description = "Master DB username"
  type        = string
}

variable "master_password" {
  description = "Master DB password"
  type        = string
  sensitive   = true
}

variable "deletion_protection" {
  description = "Enable deletion protection for the cluster"
  type        = bool
  default     = false
}

variable "storage_encrypted" {
  description = "Enable storage encryption for the cluster"
  type        = bool
  default     = true
}

variable "kms_key_id" {
  description = "KMS key ARN for storage encryption. Leave empty for aws/rds default."
  type        = string
  default     = null
}

variable "storage_type" {
  description = "aurora (standard) or aurora-iopt1 (I/O-Optimized)"
  type        = string
  default     = "aurora"
}

variable "skip_final_snapshot" {
  description = "Skip final snapshot on deletion"
  type        = bool
  default     = false
}

variable "instance_class" {
  description = "RDS instance class (e.g. db.r6g.large)"
  type        = string
}

variable "publicly_accessible" {
  description = "Whether the instance is publicly accessible"
  type        = bool
  default     = false
}

variable "availability_zones" {
  description = "List of AZs for the cluster (leave empty for AWS default)"
  type        = list(string)
  default     = []
}

variable "ca_cert_identifier" {
  description = "Certificate authority identifier for cluster instances"
  type        = string
  default     = null
}

# ── Multi-AZ ──────────────────────────────────────────────────────────────────
# For Aurora: Multi-AZ is achieved by setting cluster_instance_count >= 2
# aws_rds_cluster does not have a multi_az argument — instance count controls it
variable "cluster_instance_count" {
  description = "Number of instances. 1 = Single-AZ | 2+ = Multi-AZ"
  type        = number
  default     = 1
}

# ── Performance Insights ───────────────────────────────────────────────────────
variable "performance_insights_enabled" {
  description = "Enable Performance Insights"
  type        = bool
  default     = false
}

variable "performance_insights_mode" {
  description = "DEFAULT (Standard) or ADVANCED (detailed per-query and counter metrics)"
  type        = string
  default     = "DEFAULT"
}

variable "performance_insights_retention_period" {
  description = "Retention period for Performance Insights in days (7 or 731)"
  type        = number
  default     = 7
}

variable "performance_insights_kms_key_id" {
  description = "KMS key for Performance Insights encryption"
  type        = string
  default     = null
}

# ── Enhanced Monitoring ────────────────────────────────────────────────────────
variable "monitoring_interval" {
  description = "Enhanced Monitoring interval in seconds (0 = disabled, 60 for prod)"
  type        = number
  default     = 0
}

variable "monitoring_role_arn" {
  description = "ARN of IAM role for Enhanced Monitoring"
  type        = string
  default     = null
}

# ── Log Exports ────────────────────────────────────────────────────────────────
variable "enabled_cloudwatch_logs_exports" {
  description = "Log types to export: iam-db-auth-error, instance, postgresql"
  type        = list(string)
  default     = []
}

# ── Maintenance & Upgrades ─────────────────────────────────────────────────────
variable "auto_minor_version_upgrade" {
  description = "Enable auto minor version upgrade for cluster instances"
  type        = bool
  default     = true
}

variable "preferred_maintenance_window" {
  description = "Maintenance window (e.g. mon:05:00-mon:06:00). Empty = no preference."
  type        = string
  default     = null
}

# ── Failover Priority ─────────────────────────────────────────────────────────
variable "promotion_tier" {
  description = "Failover priority (0 = highest). null = no preference (tier 1)."
  type        = number
  default     = null
}

# ── Backup ─────────────────────────────────────────────────────────────────────
variable "backup_retention_period" {
  description = "Backup retention period in days"
  type        = number
  default     = 7
}

variable "preferred_backup_window" {
  description = "Backup window (e.g. 02:00-03:00). Empty = no preference."
  type        = string
  default     = null
}

variable "copy_tags_to_snapshot" {
  description = "Copy tags to automated snapshots"
  type        = bool
  default     = true
}

# ── Parameter Groups ───────────────────────────────────────────────────────────
variable "db_cluster_parameter_group_name" {
  description = "DB cluster parameter group name. Leave empty for default."
  type        = string
  default     = null
}

variable "db_instance_parameter_group_name" {
  description = "DB instance parameter group name. Leave empty for default."
  type        = string
  default     = null
}

# ── Engine Lifecycle ───────────────────────────────────────────────────────────
variable "engine_lifecycle_support" {
  description = "open-source-rds-extended-support or open-source-rds-extended-support-disabled"
  type        = string
  default     = "open-source-rds-extended-support-disabled"
}

variable "tags" {
  description = "Tags for resources. Use separate tags map per RDS instance."
  type        = map(string)
  default     = {}
}
