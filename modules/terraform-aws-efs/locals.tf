locals {
  base_name   = lookup(var.tags, "Name", "")
  common_tags = { for k, v in var.tags : k => v if k != "Name" }
}

# ─── EFS Config Resolution ────────────────────────────────────────────────────

locals {
  efs_configs_resolved = {
    for k, v in var.efs_configs : k => merge(v, {
      mount_targets = [
        for mt in v.mount_targets : {
          subnet_id       = can(regex("^subnet-", mt.subnet_id)) ? mt.subnet_id : var.subnet_ids[mt.subnet_id]
          security_groups = [for sg_key in mt.security_group_refs : var.external_security_group_ids[sg_key]]
        }
      ]
    })
  }
}

# ─── Mount Target Flattening ──────────────────────────────────────────────────

locals {
  mount_targets = flatten([
    for efs_key, efs_val in local.efs_configs_resolved : [
      for mt in efs_val.mount_targets : {
        efs_key         = efs_key
        subnet_id       = mt.subnet_id
        security_groups = mt.security_groups
      }
    ]
  ])
}

# ─── Access Point Flattening ──────────────────────────────────────────────────

locals {
  access_points = flatten([
    for efs_key, efs_val in local.efs_configs_resolved : [
      for ap_key, ap_val in efs_val.access_points : {
        efs_key = efs_key
        ap_key  = ap_key
        config  = ap_val
      }
    ]
  ])
}
