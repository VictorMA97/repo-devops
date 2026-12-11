# Jenkins

Jenkins local configurado **solo como código**: imagen con `plugins.txt`, configuración con
JCasC (`casc/jenkins.yaml`) y el job multibranch creado con Job DSL. No hay nada que hacer en la UI.

## Arrancar

```bash
make cluster                                   # crea kind y su red docker "kind"
mkdir -p ci/jenkins/secrets
kind get kubeconfig --internal --name devops-playbook > ci/jenkins/secrets/kubeconfig
kubectl create namespace jenkins
make jenkins-up                                # http://localhost:8081  (admin / changeme)
```

## Conceptos

| Concepto | Fichero |
|---|---|
| Pipeline declarativo | `Jenkinsfile` |
| Agentes efímeros en Kubernetes | `pod-templates/build-pod.yaml` |
| Shared library | `shared-library/vars/deployHelm.groovy` |
| Configuration as Code | `casc/jenkins.yaml` |
| Credenciales sin UI | `casc/jenkins.yaml` → `credentials` |

## Jenkins frente a GitHub Actions

Pendiente de ADR. Ideas: control del entorno y red interna (Jenkins) frente a cero mantenimiento
y ecosistema de acciones (Actions); coste de operar el servidor; seguridad de plugins.

## Pendiente (fase 4)

- Verificar `serverUrl` y permisos (ServiceAccount con RBAC en el namespace `jenkins`, en lugar de kubeconfig admin).
- Añadir stage de build de imagen con Kaniko o BuildKit rootless.
