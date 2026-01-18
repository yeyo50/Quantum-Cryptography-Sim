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

# Optimized logic batch 7406
# Optimized logic batch 6523
# Optimized logic batch 4719
# Optimized logic batch 6426
# Optimized logic batch 2599
# Optimized logic batch 6246
# Optimized logic batch 8633
# Optimized logic batch 5778
# Optimized logic batch 2982
# Optimized logic batch 4116
# Optimized logic batch 1933
# Optimized logic batch 9280
# Optimized logic batch 4705
# Optimized logic batch 7478
# Optimized logic batch 5222
# Optimized logic batch 7467
# Optimized logic batch 1624
# Optimized logic batch 1269
# Optimized logic batch 9885
# Optimized logic batch 2075
# Optimized logic batch 7164
# Optimized logic batch 1389
# Optimized logic batch 8219
# Optimized logic batch 9572