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

## Aplicacion propia: SolarQuote

En la carpeta solarquote se aplican las mismas estrategias al frontend de SolarQuote (React + Vite), el sistema de cotizacion de estructuras fotovoltaicas del proyecto de titulacion (https://github.com/solarquote-udla/solarquote).

- solarquote/docker/Dockerfile: descarga el frontend, lo compila y lo sirve con nginx
- solarquote/docker/default.conf.template: configuracion de nginx; reenvia /api al backend y muestra la etiqueta de version
- solarquote/construir-imagenes.ps1: construye las imagenes v1, v2 y v3 y las carga en Minikube
- solarquote/namespace.yaml: namespace solarquote
- solarquote/canary/: Rollout Canary (5 replicas, pasos de 20%) y Service NodePort 30084
- solarquote/bluegreen/: Rollout Blue-Green (3 replicas) y Services activo (30085) y preview (30086)

Versiones (misma aplicacion, distinta etiqueta visible en la esquina inferior derecha):

- v1: solarquote-front:v1 (etiqueta azul)
- v2: solarquote-front:v2 (etiqueta verde)
- v3: solarquote-front:v3 (etiqueta roja, version con falla simulada para el rollback)
