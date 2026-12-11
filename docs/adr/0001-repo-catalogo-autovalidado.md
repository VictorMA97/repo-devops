# ADR-0001: Repositorio como catálogo de plantillas autovalidado

- Estado: aceptado
- Fecha: 2026-11-20

## Contexto

El objetivo es un portafolio que muestre muchos conceptos DevOps (CI con Actions y Jenkins,
Kubernetes, Helm, GitOps, IaC, DevSecOps). Una colección de YAML sueltos no demuestra que las
plantillas funcionen, y varias apps distintas dispersan el esfuerzo.

## Opciones consideradas

1. Repos separados por herramienta: aislados, pero sin hilo conductor y con más mantenimiento.
2. Un repo con plantillas sin validar: rápido, pero sin garantía de calidad.
3. Un repo con una app común y CI que valida todas las plantillas.

## Decisión

Opción 3. Una única `sample-api` recorre todas las plantillas, y `validate.yml` comprueba en cada
PR que todas son válidas (actionlint, hadolint, helm lint, kubeconform, kyverno test, terraform
validate, trivy config, gitleaks).

## Consecuencias

- Toda plantilla nueva debe añadirse a `validate.yml`.
- Las plantillas comparten convenciones (no root, sin `latest`, permisos mínimos).
- Las comparaciones entre herramientas son directas, porque todas despliegan lo mismo.
