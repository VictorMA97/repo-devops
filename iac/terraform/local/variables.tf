variable "cluster_name" {
  description = "Nombre del clúster kind"
  type        = string
  default     = "devops-playbook-tf"
}

variable "install_argocd" {
  description = "Instala Argo CD con Helm tras crear el clúster"
  type        = bool
  default     = true
}

variable "argocd_chart_version" {
  description = "Versión del chart argo/argo-cd"
  type        = string
  default     = "7.7.11"
}
