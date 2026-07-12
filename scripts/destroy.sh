#!/bin/bash

echo "Destroying DEV environment"

cd ../environments/dev

terraform destroy -auto-approve

echo "Destroy completed"