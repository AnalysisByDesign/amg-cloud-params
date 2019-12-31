# --------------------------------------------------------------------------------------------
# Global tag definitions - these will be overridden at each level as required.
# These should all be lower-case for consistency and compatability
# --------------------------------------------------------------------------------------------
# common_tag_owner = "abd"             - The business unit responsible for this resource
# common_tag_project = "abd"           - Helps to identify infrastructure
# common_tag_subsystem = "unknown"     - Allows splitting of project components into groups
# common_tag_component = "unknown"     - AWS resource such as vpc, storage, database, web, app
# common_tag_environment = "unknown"   - dev, preprod, production

common_tag_owner = "abd"

common_tag_project = "amg"

common_tag_subsystem = "global"

common_tag_environment = "dev"

# --------------------------------------------------------------------------------------------
# Account specific configuration
# --------------------------------------------------------------------------------------------

# Account specific CIDR ranges - 10.16.0.0 to 10.31.255.255
account_cidr = "10.16.0.0/12"

# Does this account need to be monitored by NewRelic
newrelic_required = true

# --------------------------------------------------------------------------------------------
# Account Level Direct-Connect Configuration Options
# --------------------------------------------------------------------------------------------

connect_to_mpls = false

# --------------------------------------------------------------------------------------------
# Route53 Configuration Options
# --------------------------------------------------------------------------------------------

public_apex_domain = "analysemy.golf"

delegate_set_name = "dev-amg"

public_sub_domain = "dev-acct"

delegation_enabled = true

mx_records = [
  "10 mx00.ionos.co.uk",
  "20 mx01.ionos.co.uk",
]

# --------------------------------------------------------------------------------------------
# Docker Repository
# --------------------------------------------------------------------------------------------

docker_repository_required = true

docker_repository_name = "analysemy.golf"
