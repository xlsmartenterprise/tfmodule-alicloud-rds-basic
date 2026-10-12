variable "instance_name" {
  type        = string
  description = "RDS instance name"
}

variable "engine" {
  type        = string
  description = "Database engine type (MySQL, PostgreSQL, SQLServer, MariaDB)"
}

variable "engine_version" {
  type        = string
  description = "Database engine version"
}

variable "instance_type" {
  type        = string
  description = "Instance type (e.g., mysql.n2.small.1, pg.n2.small.1)"
}

variable "category" {
  type        = string
  description = "DB instance category: Basic, HighAvailability, or AlwaysOn (SQL Server only)"
  default     = "Basic"
}

variable "storage_type" {
  type        = string
  description = "Storage type: cloud_essd or cloud_ssd"
}

variable "instance_storage" {
  type        = number
  description = "Instance storage size in GB"
}

variable "bursting_enabled" {
  type        = bool
  description = "Whether to enable IOPS bursting for general_essd storage type. Valid for ESSD Auto-Bursting."
  default     = null
}

variable "instance_charge_type" {
  type        = string
  description = "Instance charge type: Postpaid or Prepaid"
  default     = "Postpaid"
}

variable "period" {
  type        = number
  description = "Purchase duration for Prepaid instances (in months: 1-9, 12, 24, 36, 48, 60)"
  default     = null
}

variable "auto_renew" {
  type        = bool
  description = "Enable auto-renewal for Prepaid instances"
  default     = false
}

variable "auto_renew_period" {
  type        = number
  description = "Auto-renewal period in months (1, 2, 3, 6, 12)"
  default     = 1
}

variable "vswitch_id" {
  type        = string
  description = "VSwitch ID for RDS instance deployment"
}

variable "zone_id" {
  type        = string
  description = "Availability zone ID for primary instance"
}

variable "ip_whitelist" {
  type        = list(string)
  description = "List of IP addresses or CIDR blocks allowed to access RDS"
  default     = []
}

variable "maintain_time" {
  type        = string
  description = "Maintenance window in UTC format (e.g., 03:00Z-04:00Z)"
  default     = "03:00Z-04:00Z"
}

variable "enable_public_connection" {
  type        = bool
  description = "Enable public internet connection for RDS instance"
  default     = false
}

variable "public_connection_prefix" {
  type        = string
  description = "Prefix for public connection string"
  default     = ""
}

variable "public_connection_port" {
  type        = string
  description = "Port for public connection (MySQL/MariaDB: 3306, PostgreSQL: 5432, SQL Server: 1433)"
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to the RDS instance"
  default     = {}
}
