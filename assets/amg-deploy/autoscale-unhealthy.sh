#!/bin/bash

# -------------------------------------------------------------
# Rolling restart script - could do with some enhancing!
# Use the relevant setting for 'profile' when performing
# actions against AWS.

# -------------------------------------------------------------
# When using cross-account roles, the following configuration
# is required in your ~/.aws/credentials file
#
#   [default]
#   aws_access_key_id = {your_access_key_here}
#   aws_secret_access_key = {your_secret_key_here}
#   aws_default_region = eu-west-1
#   
#   [amg-dev]
#   role_arn:arn:aws:iam::{account_number}:role/terraform
#   source_profile=default
#   
#   [amg-prod]
#   role_arn:arn:aws:iam::{account_number}:role/terraform
#   source_profile=default
# -------------------------------------------------------------

profile=$1
asg_name=$2

region=eu-west-1
sleep=180

# Get the list of instances in the ASG
instances=`aws autoscaling describe-auto-scaling-groups \
      --auto-scaling-group-name ${asg_name} \
      --no-paginate \
      --region ${region} \
      --profile ${profile} |
  jq -r '.AutoScalingGroups[].Instances[].InstanceId'`


for i in ${instances}; do

  echo "Marking ${i} as unhealthy"

  aws autoscaling set-instance-health \
        --instance-id ${i} \
        --health-status 'Unhealthy' \
        --should-respect-grace-period \
        --region ${region}  \
        --profile ${profile}

    echo Sleeping ${sleep} seconds...
    sleep ${sleep}

done



