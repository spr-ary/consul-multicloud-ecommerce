@echo off
echo Installing Consul on cluster A...
helm repo add hashicorp https://helm.releases.hashicorp.com
helm repo update
helm install consul hashicorp/consul --namespace consul --create-namespace -f manifests\consul\cluster-a-values.yaml

echo Installing Consul on cluster B...
helm install consul hashicorp/consul --namespace consul --create-namespace -f manifests\consul\cluster-b-values.yaml