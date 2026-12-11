# DevSecOps

Seguridad integrada en cada fase del ciclo, de izquierda a derecha:

| Momento | Control | Dónde |
|---|---|---|
| Commit | gitleaks, hadolint, shellcheck, ruff | `.pre-commit-config.yaml` |
| PR | gitleaks, Trivy config (K8s/Terraform/Docker) | `.github/workflows/validate.yml` |
| Build | Trivy de imagen (falla con CRITICAL corregibles) | `.github/workflows/reusable-docker.yml` |
| Publicación | SBOM CycloneDX (Syft) + firma keyless (Cosign) + atestación | `reusable-docker.yml` |
| Admisión | Kyverno: sin `latest`, sin root, firma verificada | `policies/kyverno/` |

## Probar las políticas

```bash
kyverno test security/policies/kyverno/tests
```

## En el clúster

```bash
helm repo add kyverno https://kyverno.github.io/kyverno/
helm upgrade --install kyverno kyverno/kyverno -n kyverno --create-namespace
kubectl apply -f security/policies/kyverno/
kubectl get policyreport -A      # revisar en Audit antes de pasar a Enforce
```

## Verificar una imagen publicada

```bash
cosign verify ghcr.io/victorma97/sample-api@sha256:<digest> \
  --certificate-identity "https://github.com/VictorMA97/devops-playbook/.github/workflows/reusable-docker.yml@refs/heads/main" \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com
```

Hito de la fase 5b: grabar el rechazo en modo Enforce de una imagen sin firmar y de una `:latest`.
