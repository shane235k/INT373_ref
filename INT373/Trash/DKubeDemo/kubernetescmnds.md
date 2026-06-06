kubectl get nodes
kubectl get pods
kubectl get deployments
kubectl get deployement <deployment_name>
kubectl get services
kubectl get service <service_name>
kubectl apply -f <file>.yaml
kubectl delete -f <file>.yaml
kubectl describe pod <pod_name>
kubectl logs <pod_name>
kubectl exec -it <pod_name> -- sh
kubectl scale deployment <deployment_name> --replicas=<number>
kubectl get all
minikube status
minikube service <service_name>
minikube image load <image_name>
kubectl create deployment <deployment_name> --image=<image_name>

kind create cluster --name my-first-cluster
kubectl cluster-info --context kind-my-first-cluster