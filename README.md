# tfmodule-alicloud-rds-basic

A Terraform module for deploying Alibaba Cloud RDS (Relational Database Service) instances with basic configuration. This module supports multiple database engines including MySQL, PostgreSQL, SQL Server, and MariaDB with essential features like IP whitelisting and optional public connectivity.

## Features

- Support for multiple database engines: MySQL, PostgreSQL, SQL Server, and MariaDB
- Configurable instance specifications and storage types
- IP whitelist template for security management
- Optional public internet connection
- Customizable maintenance window
- Flexible instance charging options (Postpaid/Prepaid)
- Basic category instance deployment for cost-effective solutions

## Usage

### Basic Example
```hcl
module "rds_basic" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-rds-basic"

  instance_name   = "my-mysql-db"
  engine          = "MySQL"
  engine_version  = "8.0"
  instance_type   = "mysql.n2.small.1"
  storage_type    = "cloud_essd"
  instance_storage = 20

  vswitch_id = "vsw-xxxxxxxxxxxxx"
  zone_id    = "ap-southeast-5a"

  ip_whitelist = [
    "10.0.0.0/24",
    "192.168.1.100/32"
  ]

  public_connection_port = "3306"
}
```

### PostgreSQL Example
```hcl
module "rds_postgresql" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-rds-basic"

  instance_name   = "my-postgres-db"
  engine          = "PostgreSQL"
  engine_version  = "14.0"
  instance_type   = "pg.n2.small.1"
  storage_type    = "cloud_essd"
  instance_storage = 50

  vswitch_id = "vsw-xxxxxxxxxxxxx"
  zone_id    = "ap-southeast-5a"

  ip_whitelist = ["10.0.0.0/16"]
  
  enable_public_connection  = true
  public_connection_prefix  = "mypostgres"
  public_connection_port    = "5432"

  maintain_time = "02:00Z-03:00Z"
}
```

### Prepaid Instance with Auto-Renewal
```hcl
module "rds_prepaid" {
  source = "github.com/xlsmartenterprise/tfmodule-alicloud-rds-basic"

  instance_name    = "my-sqlserver-db"
  engine           = "SQLServer"
  engine_version   = "14.0"
  instance_type    = "mssql.x2.medium.2c"
  category         = "Basic"
  storage_type     = "cloud_essd"
  instance_storage = 100

  instance_charge_type = "Prepaid"
  period               = 12
  auto_renew           = true
  auto_renew_period    = 12

  vswitch_id = "vsw-xxxxxxxxxx"
  zone_id    = "ap-southeast-5a"

  ip_whitelist           = ["192.168.0.0/16"]
  public_connection_port = "1433"
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| instance_name | RDS instance name | `string` | n/a | yes |
| engine | Database engine type (MySQL, PostgreSQL, SQLServer, MariaDB) | `string` | n/a | yes |
| engine_version | Database engine version | `string` | n/a | yes |
| instance_type | Instance type (e.g., mysql.n2.small.1, pg.n2.small.1) | `string` | n/a | yes |
| category | DB instance category: Basic, HighAvailability, or AlwaysOn (SQL Server only) | `string` | `"Basic"` | no |
| storage_type | Storage type: cloud_essd or cloud_ssd | `string` | n/a | yes |
| instance_storage | Instance storage size in GB | `number` | n/a | yes |
| bursting_enabled | Whether to enable IOPS bursting for general_essd storage type. Valid for ESSD Auto-Bursting | `bool` | `null` | no |
| instance_charge_type | Instance charge type: Postpaid or Prepaid | `string` | `"Postpaid"` | no |
| period | Purchase duration for Prepaid instances (in months: 1-9, 12, 24, 36, 48, 60) | `number` | `null` | no |
| auto_renew | Enable auto-renewal for Prepaid instances | `bool` | `false` | no |
| auto_renew_period | Auto-renewal period in months (1, 2, 3, 6, 12) | `number` | `1` | no |
| vswitch_id | VSwitch ID for RDS instance deployment | `string` | n/a | yes |
| zone_id | Availability zone ID for primary instance | `string` | n/a | yes |
| ip_whitelist | List of IP addresses or CIDR blocks allowed to access RDS | `list(string)` | `[]` | no |
| maintain_time | Maintenance window in UTC format (e.g., 03:00Z-04:00Z) | `string` | `"03:00Z-04:00Z"` | no |
| enable_public_connection | Enable public internet connection for RDS instance | `bool` | `false` | no |
| public_connection_prefix | Prefix for public connection string | `string` | `""` | no |
| public_connection_port | Port for public connection (MySQL/MariaDB: 3306, PostgreSQL: 5432, SQL Server: 1433) | `string` | n/a | yes |
| tags | Tags to apply to the RDS instance | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| instance_id | The ID of the RDS instance |
| connection_string | The internal connection string of the RDS instance |
| port | The port of the RDS instance |
| public_connection_string | The public connection string (null if public connection is disabled) |
| this_rds_bursting_enabled | Whether IOPS bursting is enabled on the RDS instance |

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5.0 |
| alicloud | >= 1.260.1, < 2.0.0 |

## Notes

- The Basic category is suitable for development, testing, and small-scale production workloads
- For production workloads requiring high availability, consider using the HighAvailability category
- IP whitelist is optional but highly recommended for security
- Public connections should be used with caution and proper security measures
- Ensure the selected instance type is available in your chosen availability zone
- Storage size cannot be decreased after creation

## Changelog

See [CHANGELOG.md](./CHANGELOG.md) for version history and changes.