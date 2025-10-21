# Script para verificar la configuración de Java
Write-Host "=== Verificación de configuración de Java ==="
Write-Host ""

# Verificar Java version
Write-Host "1. Versión de Java:"
java -version
Write-Host ""

# Verificar JAVA_HOME
Write-Host "2. Variable JAVA_HOME:"
Write-Host $env:JAVA_HOME
Write-Host ""

# Verificar que el javac (compilador) también esté usando JDK 21
Write-Host "3. Versión del compilador Java:"
javac -version
Write-Host ""

# Verificar la configuración de VS Code
Write-Host "4. Configuración de VS Code para Java:"
if (Test-Path ".\.vscode\settings.json") {
    Write-Host "Archivo .vscode\settings.json encontrado:"
    Get-Content ".\.vscode\settings.json" | Where-Object { $_ -match "java" }
} else {
    Write-Host "No se encontró archivo .vscode\settings.json"
}
Write-Host ""

Write-Host "=== Verificación completada ==="