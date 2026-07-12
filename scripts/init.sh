#!/bin/bash

echo "Initializing Terraform"

cd ../environments/dev

terraform init

echo "Terraform initialization completed"