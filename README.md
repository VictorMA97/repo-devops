# devops-playbook

Catálogo de conceptos DevOps con plantillas de ejemplo **funcionales y validadas en CI**.
Una única app (`apps/sample-api`) recorre todas las plantillas: se prueba y construye con
GitHub Actions y Jenkins, se empaqueta con Helm o Kustomize, se despliega con Argo CD y se
protege con Trivy, Cosign y Kyverno.

> Todo corre en local: Docker + [kind](https://kind.sigs.k8s.io/). Sin cuenta de cloud.

## Mapa de conceptos

| Concepto | Dónde | Herramientas |
|---|---|---|
| CI con workflows reutilizables | `.github/workflows/`, `ci/github-actions/` | GitHub Actions |
| CI con servidor propio | `ci/jenkins/` | Jenkins, JCasC, shared library |
| Contenedores | `apps/sample-api/Dockerfile`, `containers/` | Docker multi-stage, Compose |
| Kubernetes básico | `kubernetes/manifests/` | kubectl |
| Configuración por entorno | `kubernetes/kustomize/` | Kustomize |
| Empaquetado | `kubernetes/helm/charts/` | Helm |
| GitOps | `gitops/argocd/` | Argo CD, ApplicationSet |
| Infraestructura como código | `iac/` | Terraform, Ansible |
| Observabilidad | `observability/` | Prometheus, Grafana |
| DevSecOps | `security/`, `.pre-commit-config.yaml` | gitleaks, Trivy, Syft, Cosign, Kyverno |
| Decisiones | `docs/adr/` | ADR |

## Inicio rápido

```bash
make test          # tests de la app
make cluster       # clúster kind
make build load    # imagen local cargada en kind
make deploy-helm   # despliegue en el namespace dev
kubectl -n dev port-forward svc/sample-api 8080:80
curl localhost:8080/healthz
```

## Validación del propio repo

`validate.yml` comprueba en cada PR que **todas** las plantillas son válidas:
actionlint, hadolint, `helm lint` + kubeconform, `kustomize build` + kubeconform,
`terraform validate`, shellcheck, `kyverno test` y `trivy config`.

## Estado

En construcción por fases; ver la tabla de fases en `CLAUDE.md`.

## Licencia

MIT
