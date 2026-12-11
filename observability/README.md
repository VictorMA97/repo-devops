# Observabilidad

```bash
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm upgrade --install kube-prometheus-stack prometheus-community/kube-prometheus-stack \
  -n monitoring --create-namespace \
  --set grafana.adminPassword=admin \
  --set prometheus.prometheusSpec.serviceMonitorSelectorNilUsesHelmValues=false
kubectl apply -f observability/prometheusrule.yaml
```

- El `ServiceMonitor` de la app lo crea el chart cuando `serviceMonitor.enabled=true`
  y el CRD existe (`values-prod.yaml`).
- La app expone `sample_api_requests_total` en `/metrics`.

Pendiente: dashboard de Grafana versionado en `dashboards/` (JSON cargado por ConfigMap con
la etiqueta `grafana_dashboard: "1"`).
