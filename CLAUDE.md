# CLAUDE.md — devops-playbook

Contexto de traspaso desde la conversación de planificación en claude.ai (20-11-2026).
Lee este fichero entero antes de tocar nada.

## Quién y para qué

- Autor: Víctor Martín Alonso (Riku), ingeniero DevOps (4 años), máster en ciberseguridad ofensiva y defensiva.
- Objetivo: repo de **portafolio** que sirva de catálogo de conceptos DevOps con plantillas de ejemplo
  funcionales. Amplitud con calidad demostrable, no un proyecto profundo de una sola herramienta.
- Usuario de GitHub: `VictorMA97` (imágenes en `ghcr.io/victorma97/...`).
- Idioma: documentación y comentarios en **español**; nombres de ficheros, recursos y código en inglés.

## Entorno

- Windows con 32 GB de RAM, WSL2 + Docker. Sin cloud: todo corre en local.
- Clúster: **kind** (config en `scripts/kind-config.yaml`).
- CI: GitHub Actions gratuito (repo público) + Jenkins local con Docker Compose.

## Decisiones tomadas

1. **Una sola app de ejemplo** (`apps/sample-api`, Python/FastAPI con `/healthz` y `/metrics`)
   que recorre todas las plantillas: Actions, Jenkins, Helm, Kustomize, Argo CD.
2. **El repo se valida a sí mismo**: `.github/workflows/validate.yml` comprueba todas las plantillas
   en cada PR (actionlint, helm lint + kubeconform, kustomize + kubeconform, hadolint, terraform,
   shellcheck, kyverno test, trivy config). Toda plantilla nueva debe quedar cubierta por `validate.yml`.
3. **Workflows reutilizables en `.github/workflows/reusable-*.yml`** (GitHub solo permite llamarlos
   desde ahí). `ci/github-actions/` contiene composite actions y documentación.
4. **Seguridad integrada en este repo** (el antiguo repo `container-supply-chain` se eliminó):
   pre-commit + gitleaks, Trivy, SBOM con Syft, firma keyless con Cosign, políticas Kyverno
   (Audit → Enforce) con tests. Es el diferenciador del portafolio por el perfil de ciberseguridad.
5. **Jenkins como código**: JCasC + `plugins.txt`, nada configurado a mano. Agentes efímeros en kind.
6. Comparar enfoques en el README de cada carpeta (manifiestos crudos vs Kustomize vs Helm;
   Jenkins vs Actions) y registrar decisiones como ADR en `docs/adr/`.
7. Fuera de alcance: multi-cloud, alta disponibilidad real, app compleja.

## Fases (≈7-8 semanas a ritmo parcial)

| Fase | Contenido | Estado |
|---|---|---|
| 1 | Cimientos: sample-api + tests, Dockerfile, Makefile, kind, `validate.yml` | Esqueleto hecho |
| 2 | GitHub Actions: reutilizables, composite, matrix, environments, release semántico | Esqueleto (falta release) |
| 3 | Kubernetes: manifiestos → Kustomize → Helm (+ library chart `common`) | Esqueleto (falta `common`) |
| 4 | Jenkins: Compose + JCasC, Jenkinsfile con agentes en kind, shared library | Esqueleto (falta conexión a kind) |
| 5 | GitOps: Argo CD con ApplicationSet dev/prod | Esqueleto |
| 5b | DevSecOps: gitleaks, Trivy, SBOM, Cosign, Kyverno; demo de rechazo grabada | Esqueleto |
| 6 | IaC (Terraform crea kind + charts, Ansible básico) y observabilidad (ServiceMonitor, reglas, dashboard) | Esqueleto (falta dashboard y Ansible) |
| 7 | Cierre: diagrama, tabla de conceptos, GIFs, cheatsheets | Pendiente |

## Pendientes concretos (siguiente sesión)

- [ ] `git init`, primer commit y push a `github.com/VictorMA97/devops-playbook`.
- [ ] Ejecutar `make cluster && make deploy-helm` y corregir lo que falle.
- [ ] Hacer pasar `validate.yml` en verde en el primer PR.
- [ ] Fijar las acciones de GitHub por SHA (Dependabot ya está configurado para actualizarlas).
- [ ] Jenkins: conectar la Kubernetes cloud de JCasC con kind (red `kind`, credencial kubeconfig).
- [ ] Library chart `kubernetes/helm/charts/common` y hacer que `sample-api` lo use.
- [ ] `reusable-release.yml` con release-please.
- [ ] Dashboard de Grafana en JSON en `observability/dashboards/`.
- [ ] Rol de Ansible en `iac/ansible/`.
- [ ] Opcional: `ci/gitlab-ci/.gitlab-ci.yml` para comparar.
- [ ] ADRs: Kustomize vs Helm, Jenkins vs Actions, Kyverno vs Gatekeeper.

## Convenciones

- Imágenes: nunca `:latest`; tag = SHA del commit; desplegar por digest cuando sea posible.
- Contenedores: no root, `readOnlyRootFilesystem`, requests/limits siempre definidos.
- Workflows: `permissions:` explícitos y mínimos; `concurrency` en los que despliegan.
- Cada carpeta de primer nivel tiene un README corto: qué es, cuándo usarlo, cómo probarlo.
- Comandos de uso diario expuestos en el `Makefile` (`make help`).

## Comandos

```bash
make help          # lista de objetivos
make test          # tests de la sample-api
make cluster       # crea el clúster kind
make build load    # construye la imagen y la carga en kind
make deploy-helm   # despliega con Helm en dev
make jenkins-up    # levanta Jenkins local
make validate      # valida plantillas en local (requiere herramientas instaladas)
make clean         # borra clúster y Jenkins
```
