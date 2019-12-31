# --------------------------------------------------------------------------------------------
# Global tag definitions - these will be overridden at each level as required.
# These should all be lower-case for consistency and compatability
# --------------------------------------------------------------------------------------------
# common_tag_owner = "abd"             - The business unit responsible for this resource
# common_tag_project = "abd"           - Helps to identify infrastructure
# common_tag_subsystem = "unknown"     - Allows splitting of project components into groups
# common_tag_component = "unknown"     - AWS resource such as vpc, storage, database, web, app
# common_tag_environment = "unknown"   - dev, preprod, production

common_tag_component = "app"

# --------------------------------------------------------------------------------------------
# PHP delivery scaling group configuration parameters
# --------------------------------------------------------------------------------------------

name = "ec2-asg"

asg_min_size = 0

asg_desired_capacity = 0

asg_max_size = 2

alb_health_check_path = "/"

# --------------------------------------------------------------------------------------------
# Which AMI image do we want to find the latest release of
#asg_ami_image_glob = "amzn2-ami-hvm-2.0*x86_64-gp2"
#asg_ami_image_owner = "amazon"

asg_ami_image_glob = "ec2-asg-*"

asg_ami_image_owner = "653145350609"

asg_iam_profile_name = "ec2-asg"

# --------------------------------------------------------------------------------------------
# SSH Connectivity

asg_ssh_key_name = "ec2-asg"

# --------------------------------------------------------------------------------------------

rds_security_group = "db"

# --------------------------------------------------------------------------------------------
# --------------------------------------------------------------------------------------------
# --------------------------------------------------------------------------------------------

