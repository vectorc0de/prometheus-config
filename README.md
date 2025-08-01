# Prometheus Configuration Repository

This repository contains a base configuration for deploying Prometheus in a Kubernetes cluster, managed with Kustomize.

## Structure

- `base/`: Contains the core, environment-agnostic manifests for Prometheus, Alertmanager, Node Exporter, and RBAC.
- `overlays/`: Contains environment-specific customizations.
  - `development/`: Configuration for development environments (e.g., lower resource limits).
  - `production/`: Configuration for production environments (e.g., higher resources, replicas for HA).
- `Makefile`: Provides helper targets for common operations.

## Prerequisites

- `kubectl` installed and configured to point to your target Kubernetes cluster.
- A Kubernetes cluster.

## Deployment

To deploy a specific environment, use `kubectl` with the `-k` flag pointing to the desired overlay directory.

### Deploy Development Environment

```bash
kubectl apply -k overlays/development
```
or
```bash
make deploy-dev
```

### Deploy Production Environment

```bash
kubectl apply -k overlays/production
```
or
```bash
make deploy-prod
```

## Customization

To add a new environment (e.g., `staging`):

1. Create a new directory: `mkdir -p overlays/staging`
2. Create a `kustomization.yaml` inside `overlays/staging`, using `development` or `production` as a template.
3. Add any patches or resource modifications specific to the staging environment.
