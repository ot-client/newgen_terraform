resource "aws_rds_cluster" "rds" {
  cluster_identifier              = var.cluster_identifier
  engine                          = var.engine
  engine_version                  = var.engine_version != "" ? var.engine_version : null
  master_username                 = var.master_username
  master_password                 = var.master_password
  port                            = var.port
  db_subnet_group_name            = var.db_subnet_group_name
  vpc_security_group_ids          = var.vpc_security_group_ids
  storage_encrypted               = var.storage_encrypted
  kms_key_id                      = var.kms_key_id
  storage_type                    = var.storage_type
  deletion_protection             = var.deletion_protection
  skip_final_snapshot             = var.skip_final_snapshot
  availability_zones              = length(var.availability_zones) > 0 ? var.availability_zones : null
  backup_retention_period         = var.backup_retention_period
  preferred_backup_window         = var.preferred_backup_window
  preferred_maintenance_window    = var.preferred_maintenance_window
  copy_tags_to_snapshot           = var.copy_tags_to_snapshot
  db_cluster_parameter_group_name = var.db_cluster_parameter_group_name
  enabled_cloudwatch_logs_exports = var.enabled_cloudwatch_logs_exports
  engine_lifecycle_support        = var.engine_lifecycle_support

  tags = merge(
    { Name = var.cluster_identifier },
    local.common_tags
  )
}

resource "aws_rds_cluster_instance" "rds_instance" {
  count              = var.cluster_instance_count
  identifier         = "${var.cluster_identifier}-${count.index + 1}"
  cluster_identifier = aws_rds_cluster.rds.id
  instance_class     = var.instance_class
  engine             = var.engine
  engine_version     = var.engine_version != "" ? var.engine_version : null
  publicly_accessible = var.publicly_accessible

  performance_insights_enabled          = var.performance_insights_enabled
  performance_insights_mode             = var.performance_insights_enabled ? var.performance_insights_mode : null
  performance_insights_retention_period = var.performance_insights_enabled ? var.performance_insights_retention_period : null
  performance_insights_kms_key_id       = var.performance_insights_enabled ? var.performance_insights_kms_key_id : null

  monitoring_interval             = var.monitoring_interval
  monitoring_role_arn             = var.monitoring_interval > 0 ? var.monitoring_role_arn : null
  promotion_tier                  = var.promotion_tier
  auto_minor_version_upgrade      = var.auto_minor_version_upgrade
  preferred_maintenance_window    = var.preferred_maintenance_window
  db_parameter_group_name         = var.db_instance_parameter_group_name
  ca_cert_identifier              = var.ca_cert_identifier

  tags = merge(
    { Name = "${var.cluster_identifier}-${count.index + 1}" },
    local.common_tags
  )
}
