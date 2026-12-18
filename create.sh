#!/bin/bash
set -e

docker build -t 127.0.0.1:5000/file-server:v1 server_image
docker push 127.0.0.1:5000/file-server:v1

kubectl apply -f k8s/minio-service.yaml
kubectl apply -f k8s/minio-statefulset.yaml
kubectl apply -f k8s/server-deployment.yaml
kubectl apply -f k8s/server-service.yaml

kubectl get pods
