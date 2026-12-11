# GitHub Actions

## Conceptos que se muestran

| Concepto | Fichero |
|---|---|
| Workflow reutilizable (`workflow_call`) | `.github/workflows/reusable-test.yml`, `reusable-docker.yml` |
| Workflow llamador que compone reutilizables | `.github/workflows/sample-api.yml` |
| Composite action | `composite-actions/setup-tools/` |
| Matrix desde input JSON | `reusable-test.yml` (`fromJSON`) |
| Permisos mínimos por job | todos (`permissions:`) |
| OIDC sin secretos (firma keyless) | `reusable-docker.yml` (`id-token: write`) |
| Caché de dependencias y de capas | `setup-python` cache, `cache-from: type=gha` |
| Concurrency | `sample-api.yml` |
| Filtros por ruta | `sample-api.yml` (`paths:`) |

## Por qué los reutilizables están en `.github/workflows/`

GitHub solo permite llamar a workflows reutilizables desde ese directorio. Aquí viven las
composite actions y la documentación.

## Pendiente

- `reusable-release.yml` con release-please (versionado semántico y changelog).
- Environments `dev`/`prod` con aprobación manual para despliegues.
- Fijar las acciones por SHA.
