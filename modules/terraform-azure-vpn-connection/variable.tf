variable "existing_lng_id" {
  description = "ID of an existing Local Network Gateway. If provided, skips LNG creation."
  type        = string
  default     = null
}

variable "local_network_gateway_name" {
  description = "The name of the local network gateway."
  type        = string
  default     = null
}

variable "resource_group_name" {
  description = "The name of the resource group."
  type        = string
}

variable "location" {
  description = "The Azure region."
  type        = string
}

variable "local_gateway_address" {
  description = "The IP address of the on-premises VPN device."
  type        = string
  default     = null
}

variable "local_address_space" {
  description = "The list of on-premises IP address ranges."
  type        = list(string)
  default     = null
}

variable "connection_name" {
  description = "The name of the virtual network gateway connection."
  type        = string
}

variable "virtual_network_gateway_id" {
  description = "The ID of the virtual network gateway."
  type        = string
}

variable "shared_key" {
  description = "The shared PKI key."
  type        = string
  sensitive   = true
}

variable "connection_mode" {
  description = "The connection mode (Default, InitiatorOnly, ResponderOnly)."
  type        = string
  default     = "Default"
}

variable "connection_protocol" {
  description = "The connection protocol (IKEv1, IKEv2)."
  type        = string
  default     = "IKEv2"
}

variable "dpd_timeout_seconds" {
  description = "Dead Peer Detection timeout."
  type        = number
  default     = 45
}

# IPsec Policy variables with defaults from User Requirement
variable "dh_group" {
  type    = string
  default = "DHGroup14"
}

variable "ike_encryption" {
  type    = string
  default = "AES256"
}

variable "ike_integrity" {
  type    = string
  default = "SHA256"
}

variable "ipsec_encryption" {
  type    = string
  default = "AES256"
}

variable "ipsec_integrity" {
  type    = string
  default = "SHA256"
}

variable "pfs_group" {
  type    = string
  default = "PFS2048"
}

variable "sa_datasize" {
  type    = number
  default = 102400000
}

variable "sa_lifetime" {
  type    = number
  default = 27000
}

variable "tags" {
  description = "A mapping of tags to assign to the resource."
  type        = map(string)
  default     = {}
}

variable "private_ip_address_enabled" {
  description = "Whether to use Azure Private IP Address for the connection."
  type        = bool
  default     = false
}

variable "enable_bgp" {
  description = "Whether to enable BGP for the connection."
  type        = bool
  default     = false
}

variable "use_policy_based_traffic_selectors" {
  description = "Whether to use policy-based traffic selectors."
  type        = bool
  default     = false
}

variable "enable_delete_lock" {
  description = "Enable delete lock on the VPN Connection."
  type        = bool
  default     = false
}
