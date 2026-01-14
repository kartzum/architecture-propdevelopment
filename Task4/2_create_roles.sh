#!/bin/bash

NAMESPACE="smart-home"

if kubectl get namespace "$NAMESPACE" > /dev/null 2>&1; then
  echo "Namespace ${NAMESPACE} exists"
else
  echo "Namespace ${NAMESPACE} not exists. Creating..."
  kubectl create namespace "$NAMESPACE"
  if [ $? -eq 0 ]; then
    echo "Namespace ${NAMESPACE} created"
  else
    echo "Can not create namespace ${NAMESPACE}"
    exit 1
  fi
fi

# Create roles
kubectl apply -f smart-home-ns-admin-role.yaml
kubectl apply -f smart-home-ns-developer-role.yaml

echo "Done"
