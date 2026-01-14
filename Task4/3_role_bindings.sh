#!/bin/bash

NAMESPACE="smart-home"

kubectl apply -f smart-home-ns-admin-rolebinding.yaml
kubectl apply -f smart-home-ns-developer-rolebinding.yaml

echo "Done"
