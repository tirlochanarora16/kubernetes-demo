set -e 

NAME="k8s-api"
USERNAME="tirlochan"
IMAGE="$USERNAME/$NAME:latest"

echo "Building Docker Image -> $IMAGE"
docker build -t $IMAGE .

echo "Pushing Docker Image -> $IMAGE"
docker push $IMAGE

echo "Applying K8s Manifests"
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

echo "Getting Pods..."
kubectl get pods

echo "Getting Services..."
kubectl get services

echo "Fetching the main service..."
kubectl get services devops-kubernetes-api-service