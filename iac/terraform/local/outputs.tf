output "kubeconfig_path" {
  description = "Ruta del kubeconfig generado"
  value       = kind_cluster.this.kubeconfig_path
}

output "endpoint" {
  description = "Endpoint del API server"
  value       = kind_cluster.this.endpoint
}
