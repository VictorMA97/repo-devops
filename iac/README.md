# Infraestructura como código

## Terraform (`terraform/local`)

Crea un clúster kind e instala Argo CD con el provider de Helm: el mismo flujo que en cloud
(provisionar → instalar plataforma), pero gratis y en local.

```bash
cd iac/terraform/local
terraform init
terraform apply
terraform destroy
```

## Ansible (`ansible/`) — pendiente

Rol para preparar un nodo Linux (Docker, kind, kubectl, helm) con inventario de ejemplo.
Sirve también para un homelab.
