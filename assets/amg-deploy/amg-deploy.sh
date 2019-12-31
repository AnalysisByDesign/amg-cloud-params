#!/bin/bash

# ---------------------------------------------
# NOTE - This script lives in source control
#  - but must be manually placed in the
#  - /builds folder on the target server
#  - BEFORE creating the AMI.
#
# This could be changed to deploy this script
# from source control or S3 bucket from within
# the user data script during server startup.
#
# Requirements
# - git, tree, php7.3, niginx, htop, composer
# - php-pear php-mbstring php-xml php-gd php-soap
# ---------------------------------------------

version="v1.0"

# ---------------------------------------------
# Get parameters from the command line
# Eg. preprod used in AWS resource
environment=$1
if [ "${environment}" == "" ]; then
    echo "No environment supplied..."
    exit 1
fi
name=$2
if [ "${name}" == "" ]; then
    echo "No application name supplied..."
    exit 1
fi

build_num=`date "+%Y-%m-%d-%H%M"`

release_tag="prod_website"

## Git repository for the application
#repo_user=`aws ssm get-parameter --with-decryption --name "/${environment}-proofs/${name}/jenkins/username" | \
#              jq -r '.Parameter.Value'`
#repo_pwd=`aws ssm get-parameter --with-decryption --name "/${environment}-proofs/${name}/jenkins/password" | \
#              jq -r '.Parameter.Value'`
#
## RDS user details
#connection_string="db-rw.int.proofs.${environment}.ringgo.cloud"
#db_username=`aws ssm get-parameter --with-decryption --name "/${environment}-proofs/${name}/database/username" | \
#              jq -r '.Parameter.Value'`
#db_password=`aws ssm get-parameter --with-decryption --name "/${environment}-proofs/${name}/database/password" | \
#              jq -r '.Parameter.Value'`

echo "-----------------------------------------"
echo Starting application deployment - ${version}

# ---------------------------------------------
# Now we are ready to do things!
echo Stopping NginX
systemctl stop nginx

# ---------------------------------------------
echo Clean logs areas
rm -rf /var/log/nginx/*

# ---------------------------------------------
# Change to the correct working directory
cd /builds

# ---------------------------------------------
echo Clone the app repository for tag ${release_tag}
git clone -b ${release_tag} --single-branch --depth 1 \
      ssh://git-codecommit.eu-west-1.amazonaws.com/v1/repos/amg-website ${build_num} > /dev/null

# ---------------------------------------------
echo Preparing application config files in ${config_path}
cd /builds/${build_num}


# ---------------------------------------------
### DONE TO HERE
# ---------------------------------------------


# ---------------------------------------------
echo Prepare the app DB config file with user ${db_username}
echo in ${db_conf_file}
sed -i "s/PLACEHOLDER_CONN/${connection_string}/" ${db_conf_file}
sed -i "s/PLACEHOLDER_DB_USER/${db_username}/" ${db_conf_file}
sed -i "s/PLACEHOLDER_DB_PWD/${db_password}/" ${db_conf_file}

# ---------------------------------------------
echo Prepare the app S3 config file for s3://${s3_bucket}
echo in ${s3_conf_file}
sed -i "s/PLACEHOLDER_S3_PATH/${s3_bucket}/" ${s3_conf_file}

# ---------------------------------------------
echo Prepare the NewRelic PHP Application name
sed -i "s/PLACEHOLDER_APP_NAME/Permit Proofs (${environment})/" /etc/php/7.2/mods-available/newrelic.ini

# ---------------------------------------------
echo Run composer install and preparation
composer install > /dev/null

# ---------------------------------------------
# Set up the environments and stuff
# Set permissions
cd /builds
chown -R www-data:www-data ${build_num}

# ---------------------------------------------
# Swap the release symlink, start apache and finish!
rm -f release 2>/dev/null; ln -s ./${build_num} ./release

echo Restart nginx
systemctl start nginx

echo App deploy complete!
echo "-----------------------------------------"

