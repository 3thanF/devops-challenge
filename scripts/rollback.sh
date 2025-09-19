#!/bin/bash
# Rollback helper script
BUILD_TAG=$1
ENVIRONMENT=${2:-staging}

echo "Rolling back to build $BUILD_TAG in $ENVIRONMENT"

if [ -d "kubernetes/manifests" ]; then
    git checkout build-$BUILD_TAG -- kubernetes/manifests/$ENVIRONMENT/
    kubectl apply -f kubernetes/manifests/$ENVIRONMENT/
elif [ -d "kubernetes/helm-chart" ]; then
    helm rollback sample-app $BUILD_TAG --namespace $ENVIRONMENT
else
    echo "No rollback method found!"
    exit 1
fi