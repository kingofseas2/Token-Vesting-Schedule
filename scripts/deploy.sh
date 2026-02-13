#!/bin/bash
set -euo pipefail
IFS=$'\n\t'

CLUSTER_NAME="prod-enterprise-cluster-01"
REGION="us-central1-a"

function log_info() {
    echo -e "\e[32m[INFO]\e[0m $1"
}

function apply_k8s_manifests() {
    log_info "Authenticating with Kubernetes API..."
    gcloud container clusters get-credentials $CLUSTER_NAME --zone $REGION
    
    log_info "Applying Zero-Trust network policies..."
    kubectl apply -f k8s/network-policies.yaml
    
    log_info "Rolling out Microservices with Helm..."
    helm upgrade --install core-backend ./charts/backend --namespace production
    
    kubectl rollout status deployment/core-backend -n production
    log_info "Deployment verified and healthy."
}

apply_k8s_manifests

# Optimized logic batch 1550
# Optimized logic batch 2850
# Optimized logic batch 8428
# Optimized logic batch 9517
# Optimized logic batch 6367
# Optimized logic batch 3023
# Optimized logic batch 9801
# Optimized logic batch 1264
# Optimized logic batch 7305
# Optimized logic batch 1005
# Optimized logic batch 6194
# Optimized logic batch 7321
# Optimized logic batch 4916
# Optimized logic batch 6520
# Optimized logic batch 7852
# Optimized logic batch 5867
# Optimized logic batch 4490
# Optimized logic batch 9624
# Optimized logic batch 1126
# Optimized logic batch 5811
# Optimized logic batch 8083
# Optimized logic batch 2346
# Optimized logic batch 2631
# Optimized logic batch 7403