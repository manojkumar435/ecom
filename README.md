# ecommerce-devops
Minimal e-commerce Flask app with Dockerfile, Kubernetes manifests, Terraform infra and GitHub Actions pipeline.

## Structure
- app/: Flask app + templates + static
- Dockerfile: builds app image
- k8s/: Kubernetes deployment and service yaml
- infra/: Terraform files for ACR and AKS
- .github/workflows/deploy.yml: CI/CD pipeline (needs repository secrets)

## Local run
cd app
python -m venv .venv
.\.venv\Scripts\activate
pip install -r requirements.txt
python app.py

## Build Docker image
docker build -t <yourdockerhubuser>/ecommerce-flask-app:latest .
docker push <yourdockerhubuser>/ecommerce-flask-app:latest

## Deploy to AKS (after configuring kubectl/credentials)
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
