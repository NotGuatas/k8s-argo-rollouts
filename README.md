# Despliegue progresivo con Argo Rollouts

Tarea individual: despliegue progresivo de una aplicacion en Kubernetes (Minikube) con Argo Rollouts, usando las estrategias Canary y Blue-Green, promocion manual y rollback.

## Estructura

- canary/rollout.yaml: Rollout con estrategia Canary (incrementos de 20%, pausas manuales y de 2 minutos)
- canary/service.yaml: Service NodePort 30081
- bluegreen/rollout.yaml: Rollout con estrategia Blue-Green (promocion manual)
- bluegreen/services.yaml: Services activo (30082) y preview (30083)

## Versiones

- v1: argoproj/rollouts-demo:blue
- v2: argoproj/rollouts-demo:yellow
- v3 (version con falla simulada): argoproj/rollouts-demo:red

## Comandos principales

```bash
kubectl create namespace rollouts-demo
kubectl apply -f canary/ -n rollouts-demo
kubectl apply -f bluegreen/ -n rollouts-demo

kubectl argo rollouts set image app-canary app=argoproj/rollouts-demo:yellow
kubectl argo rollouts promote app-canary
kubectl argo rollouts abort app-canary
kubectl argo rollouts undo app-canary

kubectl argo rollouts dashboard
```
