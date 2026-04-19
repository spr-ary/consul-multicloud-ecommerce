@echo off
echo ==== Consul Pods ====
kubectl get pods -n consul

echo ==== App Pods ====
kubectl get pods -n ecommerce

echo ==== Services ====
kubectl get svc -n ecommerce

echo ==== Peering ====
kubectl get peeringacceptors -A
kubectl get peeringdialers -A

echo ==== Traffic Config ====
kubectl get exportedservices -A
kubectl get serviceresolvers -A