# Argo CD Bootstrap

## Purpose
Install Argo CD on the production EKS cluster and connect it to the infrastructure Git repository.

## Prerequisites
- Production EKS cluster is available.
- kubectl is configured for the correct EKS cluster.
- Helm is installed.
- Infrastructure repository is accessible.

## Install Argo CD

Add the official Argo Helm repository:

    helm repo add argo https://argoproj.github.io/argo-helm
    helm repo update

Install Argo CD:

    helm upgrade --install argocd argo/argo-cd --namespace argocd --create-namespace --wait

## Deploy Applications

First deploy External Secrets Operator:

    kubectl apply -f .\infrastructure\argocd\applications\external-secrets-app.yaml

Wait until the operator is healthy and its CRDs are established.

Then deploy Bagisto:

    kubectl apply -f .\infrastructure\argocd\applications\bagisto-app.yaml

## Important
- Do not deploy until the EKS cluster and required AWS infrastructure are ready.
- Configure IAM role ARN placeholders before deployment.
- Verify External Secrets Operator readiness before deploying Bagisto.
- Never commit credentials or secrets to this repository.
