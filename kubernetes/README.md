# Kubernetes: tres formas de desplegar lo mismo

| Enfoque | Carpeta | Cuándo usarlo |
|---|---|---|
| Manifiestos crudos | `manifests/` | Aprender, casos de un solo entorno |
| Kustomize | `kustomize/` | Variaciones por entorno sin plantillas; nativo en `kubectl -k` |
| Helm | `helm/charts/` | Distribuir y versionar paquetes con parámetros; ecosistema de charts |

Las tres despliegan la misma `sample-api` con las mismas buenas prácticas: probes, requests/limits,
no root, `readOnlyRootFilesystem`, capacidades eliminadas y token de ServiceAccount no montado.

```bash
kubectl apply -f manifests/sample-api.yaml
kubectl apply -k kustomize/overlays/dev
helm upgrade --install sample-api helm/charts/sample-api -n dev --create-namespace -f helm/charts/sample-api/values-dev.yaml
```

Pendiente: library chart `helm/charts/common` y ADR "Kustomize frente a Helm".
