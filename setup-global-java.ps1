# Script para configurar Java 21 globalmente en VS Code
Write-Host "=== Configuración Global de Java 21 en VS Code ==="
Write-Host ""

# Crear configuración global para todos los proyectos
$userSettingsPath = "$env:APPDATA\Code\User\settings.json"
Write-Host "Ruta de configuración global: $userSettingsPath"

if (Test-Path $userSettingsPath) {
    Write-Host "✅ Archivo de configuración global encontrado"
    Write-Host "Contenido actual relacionado con Java:"
    Get-Content $userSettingsPath | Where-Object { $_ -match "java" }
} else {
    Write-Host "❌ No se encontró archivo de configuración global"
    Write-Host "Se creará automáticamente al agregar configuraciones"
}

Write-Host ""
Write-Host "Para configurar globalmente, agrega esto a tu User Settings:"
Write-Host '{
    "java.jdt.ls.java.home": "C:\\Program Files\\Java\\jdk-21",
    "java.configuration.runtimes": [
        {
            "name": "JavaSE-21", 
            "path": "C:\\Program Files\\Java\\jdk-21"
        }
    ],
    "java.compile.nullAnalysis.mode": "automatic"
}'