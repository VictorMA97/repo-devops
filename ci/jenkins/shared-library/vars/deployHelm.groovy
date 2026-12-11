// Paso reutilizable: despliegue con Helm desde cualquier Jenkinsfile.
// Uso: deployHelm(release: 'x', chart: 'path', namespace: 'dev', valuesFile: 'v.yaml', tag: 'sha')
def call(Map args) {
  ['release', 'chart', 'namespace'].each { k ->
    if (!args[k]) { error "deployHelm: falta el parámetro '${k}'" }
  }
  container('helm') {
    withCredentials([file(credentialsId: 'kind-kubeconfig', variable: 'KUBECONFIG')]) {
      def values = args.valuesFile ? "-f ${args.valuesFile}" : ''
      def tag    = args.tag ? "--set image.tag=${args.tag}" : ''
      sh """
        helm upgrade --install ${args.release} ${args.chart} \
          -n ${args.namespace} --create-namespace ${values} ${tag} \
          --wait --timeout 5m --atomic
      """
    }
  }
}
