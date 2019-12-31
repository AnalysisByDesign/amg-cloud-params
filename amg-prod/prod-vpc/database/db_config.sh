#!/bin/bash

build_resources="database/rds-aurora"
statefile_basename="${vpc_name}/database/aurora"

# These are special params for RDS that we need to configure through Bash
export TF_VAR_name="db"
export TF_VAR_final_snapshot_identifier="${TF_VAR_name}-${theDTS}"
