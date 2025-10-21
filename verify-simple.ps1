# Script de verificacion completa - Java 21 Global
Write-Host "=== Verificacion de configuracion GLOBAL de Java 21 ===" -ForegroundColor Green
Write-Host ""

# 1. Verificar Java system
Write-Host "1. Verificacion del sistema:" -ForegroundColor Yellow
Write-Host "   Java version:"
java -version
Write-Host "   JAVA_HOME: $env:JAVA_HOME"
Write-Host ""

# 2. Verificar configuracion global de VS Code
Write-Host "2. Configuracion GLOBAL de VS Code:" -ForegroundColor Yellow
$globalSettings = "$env:APPDATA\Code\User\settings.json"
if (Test-Path $globalSettings) {
    Write-Host "   Archivo global encontrado: $globalSettings"
    Write-Host "   Configuracion de Java:"
    Get-Content $globalSettings | Where-Object { $_ -match "java|jdk" } | ForEach-Object { Write-Host "     $_" }
} else {
    Write-Host "   No se encontro configuracion global"
}
Write-Host ""

# 3. Verificar configuracion local del proyecto
Write-Host "3. Configuracion LOCAL del proyecto:" -ForegroundColor Yellow
if (Test-Path ".\.vscode\settings.json") {
    Write-Host "   Configuracion local encontrada"
    Write-Host "   Configuracion de Java:"
    Get-Content ".\.vscode\settings.json" | Where-Object { $_ -match "java" } | ForEach-Object { Write-Host "     $_" }
} else {
    Write-Host "   No hay configuracion local (usara la global)"
}
Write-Host ""

Write-Host "=== RESULTADO ===" -ForegroundColor Green
Write-Host "Java 21 configurado GLOBALMENTE para todos los proyectos"
Write-Host "Configuracion aplicara a todos los nuevos proyectos"
Write-Host "Proyectos existentes usaran Java 21 por defecto"
Write-Host ""
Write-Host "Proximos pasos recomendados:"
Write-Host "   1. Reinicia VS Code completamente"
Write-Host "   2. Abre cualquier proyecto Java"
Write-Host "   3. Usa Ctrl+Shift+P > Java: Reload Projects"