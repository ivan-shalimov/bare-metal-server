# Grafana Dashboards

This document provides descriptions of all Grafana dashboards used in the monitoring setup. Some dashboards downloaded from the internet have been adjusted to better suit this system.

## Installation
Just run following comands to recreate config map.

```bash
kubectl delete configmap grafana-dashboards

kubectl create configmap grafana-dashboards --namespace=monitoring --from-file="k3s-cluster-monitoring.json" --from-file="asp-net-core.json" --from-file="asp-net-core-endpoints.json"

kubectl label configmap grafana-dashboards grafana_dashboard=1 --namespace=monitoring
```
Need to continue investigation to find the better way to maintain grafana dasboard actual. Maybe, create some shall script to generate config map and apply it.

## Available Dashboards

### K3S Cluster Monitoring
Provides comprehensive information about Kubernetes cluster resources including nodes, pods, deployments, and resource utilization.

- **Source URL:** https://grafana.com/grafana/dashboards/15282-k8s-rke-cluster-monitoring/
- **file:** k3s-cluster-monitoring.json

### ASP.NET Core Application Monitoring
General dashboard for monitoring the overall health and performance of ASP.NET Core applications.

- **Source URL:** https://grafana.com/grafana/dashboards/19924-asp-net-core/
- **file:** ASP.NET Core.json

### ASP.NET Core Endpoint Monitoring
Provides detailed metrics for specific API endpoints, including request rates, response times, and error rates by route.

- **Source URL:** https://grafana.com/grafana/dashboards/19925-asp-net-core-endpoint/
- **file:** ASP.NET Core Endpoint.json

