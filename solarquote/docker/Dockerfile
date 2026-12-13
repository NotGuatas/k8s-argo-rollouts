# Imagen del frontend de SolarQuote para Kubernetes.
# Se construye dos veces con distinto APP_VERSION para tener v1 y v2.

# Etapa 1: descargar el codigo del frontend desde el repositorio de la tesis
FROM alpine/git AS codigo
ARG REPO=https://github.com/solarquote-udla/solarquote.git
ARG RAMA=main
RUN git clone --depth 1 --branch ${RAMA} ${REPO} /src

# Etapa 2: compilar el frontend (React + Vite)
FROM node:22-alpine AS build
WORKDIR /app
COPY --from=codigo /src/02_codigo_fuente/frontend/ .
RUN npm ci
RUN npm run build

# Etapa 3: servir los archivos compilados con nginx
FROM nginx:1.27-alpine
ARG APP_VERSION=v1
ARG APP_COLOR=#2563eb
ENV APP_VERSION=${APP_VERSION} \
    APP_COLOR=${APP_COLOR} \
    BACKEND_HOST=localhost \
    NGINX_ENTRYPOINT_LOCAL_RESOLVERS=1
COPY --from=build /app/dist /usr/share/nginx/html
COPY default.conf.template /etc/nginx/templates/default.conf.template
RUN printf '{"app":"solarquote-frontend","version":"%s"}\n' "${APP_VERSION}" > /usr/share/nginx/html/version.json
EXPOSE 80
