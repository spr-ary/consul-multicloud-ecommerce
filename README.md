# Consul Multi-Cluster / Multi-Cloud E-Commerce Demo

## Overview
This repository contains the code, manifests, scripts, and documentation for building a multi-cluster e-commerce application using HashiCorp Consul as a service mesh platform. The application used is Google's Online Boutique / microservices-demo.

## References and Acknowledgements
This project is based on and acknowledges the following original sources:

1. GoogleCloudPlatform/microservices-demo  
   https://github.com/GoogleCloudPlatform/microservices-demo

2. TechWorld with Nana – Consul Crash Course  
   https://www.youtube.com/watch?v=s3I1kKKfjtQ

3. Nana reference repository  
   https://gitlab.com/twn-youtube/consul-crash-course

4. HashiCorp Consul Helm / Kubernetes documentation  
   https://developer.hashicorp.com/consul/docs/reference/k8s/helm

5. HashiCorp Consul ports reference  
   https://developer.hashicorp.com/consul/docs/reference/architecture/ports

## Repository Structure
- `gcp-source/` original/reference clone of Google microservices-demo
- `nana-source/` original/reference clone of Nana's Consul crash course repo
- `manifests/app/` application deployment manifests
- `manifests/consul/` Consul values files, peering files, and failover traffic config
- `scripts/` deployment and validation scripts
- `docs/screenshots/` evidence screenshots
- `report/` notes and supporting references

## Architecture
- Cluster A: primary Kubernetes cluster
- Cluster B: secondary Kubernetes cluster
- Consul installed on both clusters
- Google Online Boutique deployed on Kubernetes
- Cluster peering configured in Consul
- Service failover configured using Consul traffic management

## Deployment Flow
1. Install Consul with Helm on both clusters
2. Deploy the Online Boutique app
3. Enable Consul sidecar injection
4. Configure cluster peering
5. Export services across clusters
6. Configure failover using ServiceResolver
7. Validate pods, services, and traffic behavior

## Notes
- Publicly available GCP images can be used instead of rebuilding source images.
- This repository includes original references and adapted files for educational use.
- Original authors are acknowledged above.

## Evidence
See `docs/screenshots/` for:
- repository structure
- cloned source code references
- manifest files
- scripts
- Consul YAML files
- validation commands and outputs
- any successful deployment / partial runtime evidence