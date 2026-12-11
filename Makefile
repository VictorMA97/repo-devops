CLUSTER   ?= devops-playbook
IMAGE     ?= sample-api
TAG       ?= dev
NAMESPACE ?= dev
CHART     := kubernetes/helm/charts/sample-api

.DEFAULT_GOAL := help

.PHONY: help
help: ## Muestra esta ayuda
	@grep -E '^[a-zA-Z_-]+:.*?## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-16s\033[0m %s\n", $$1, $$2}'

.PHONY: test
test: ## Ejecuta los tests de la sample-api
	cd apps/sample-api && pip install -q -r requirements-dev.txt && pytest -q

.PHONY: cluster
cluster: ## Crea el clúster kind
	kind create cluster --name $(CLUSTER) --config scripts/kind-config.yaml

.PHONY: build
build: ## Construye la imagen local
	docker build -t $(IMAGE):$(TAG) apps/sample-api

.PHONY: load
load: ## Carga la imagen en kind
	kind load docker-image $(IMAGE):$(TAG) --name $(CLUSTER)

.PHONY: deploy-helm
deploy-helm: ## Despliega con Helm en dev
	helm upgrade --install sample-api $(CHART) -n $(NAMESPACE) --create-namespace \
		-f $(CHART)/values-dev.yaml --set image.repository=$(IMAGE) --set image.tag=$(TAG)

.PHONY: deploy-kustomize
deploy-kustomize: ## Despliega con Kustomize (overlay dev)
	kubectl apply -k kubernetes/kustomize/overlays/dev

.PHONY: jenkins-up
jenkins-up: ## Levanta Jenkins local
	docker compose -f ci/jenkins/docker-compose.yml up -d --build

.PHONY: jenkins-down
jenkins-down: ## Para Jenkins local
	docker compose -f ci/jenkins/docker-compose.yml down

.PHONY: validate
validate: ## Valida las plantillas en local
	helm lint $(CHART)
	helm template sample-api $(CHART) | kubeconform -strict -summary -ignore-missing-schemas
	for o in kubernetes/kustomize/overlays/*; do kustomize build $$o | kubeconform -strict -summary; done
	hadolint apps/sample-api/Dockerfile
	kyverno test security/policies/kyverno/tests
	terraform -chdir=iac/terraform/local init -backend=false -input=false && terraform -chdir=iac/terraform/local validate

.PHONY: clean
clean: ## Borra el clúster y Jenkins
	-kind delete cluster --name $(CLUSTER)
	-docker compose -f ci/jenkins/docker-compose.yml down -v
