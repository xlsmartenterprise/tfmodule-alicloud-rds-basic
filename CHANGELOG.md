# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.1] - 2026-10-12

### Added
- Support for `bursting_enabled` parameter on `alicloud_db_instance` resource to prevent state drift
- New output `this_rds_bursting_enabled`

## [1.0.0] - 2026-01-08

### Added
- Initial release of Alicloud RDS Basic Terraform module
- Support for multiple database engines:
  - MySQL
  - PostgreSQL
  - SQL Server
  - MariaDB
- Core RDS instance configuration with customizable specifications
- Flexible instance charging options (Postpaid/Prepaid with auto-renewal)
- IP whitelist template for security management
- Optional public internet connection with configurable prefix and port
- Configurable maintenance window for scheduled updates
- Flexible storage configuration (cloud_essd and cloud_ssd)
- VPC and VSwitch integration for network isolation
- Availability zone selection for instance placement
- Tag support for resource organization and cost allocation
- Comprehensive outputs:
  - Instance ID
  - Internal connection string
  - Port number
  - Public connection string (when enabled)