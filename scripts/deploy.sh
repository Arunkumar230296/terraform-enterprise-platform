#!/bin/bash

echo "Deploying DEV environment"

cd ../environments/dev

terraform validate

terraform plan

terraform apply -auto-approve

echo "Deployment completed"