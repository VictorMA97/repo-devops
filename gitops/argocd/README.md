# GitOps con Argo CD

```bash
kubectl create namespace argocd
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
kubectl apply -f gitops/argocd/applicationset.yaml
kubectl -n argocd port-forward svc/argocd-server 8443:443
```

- `dev` se sincroniza solo (prune + selfHeal).
- `prod` requiere sincronización manual: el diff se revisa antes de aplicar.

Pendiente: patrón app-of-apps para instalar también los componentes de plataforma
(Kyverno, kube-prometheus-stack) desde Git, e instalar Argo CD con Helm desde Terraform.
