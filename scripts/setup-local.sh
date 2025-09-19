#!/bin/bash
terraform -chdir=terraform/environments/local init
terraform -chdir=terraform/environments/local apply -auto-approve