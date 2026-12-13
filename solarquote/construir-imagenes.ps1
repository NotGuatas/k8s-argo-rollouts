# Construye las tres versiones del frontend de SolarQuote y las carga en Minikube.
# Ejecutar desde la carpeta solarquote del repositorio:
#   cd C:\k8s-argo-rollouts\solarquote
#   powershell -ExecutionPolicy Bypass -File .\construir-imagenes.ps1

$versiones = @(
    @{ tag = "v1"; color = "#2563eb" },  # azul  - version estable
    @{ tag = "v2"; color = "#16a34a" },  # verde - version nueva
    @{ tag = "v3"; color = "#dc2626" }   # rojo  - version con falla simulada (rollback)
)

foreach ($v in $versiones) {
    Write-Host "Construyendo solarquote-front:$($v.tag)..."
    docker build -t "solarquote-front:$($v.tag)" `
        --build-arg APP_VERSION=$($v.tag) `
        --build-arg APP_COLOR=$($v.color) `
        .\docker
    if ($LASTEXITCODE -ne 0) { Write-Host "Error construyendo $($v.tag)"; exit 1 }

    Write-Host "Cargando solarquote-front:$($v.tag) en Minikube..."
    minikube image load "solarquote-front:$($v.tag)"
}

Write-Host "Imagenes disponibles en Minikube:"
minikube image ls | Select-String solarquote
