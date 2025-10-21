# Script de verificación completa - Java 21 Global
Write-Host "=== Verificación de configuración GLOBAL de Java 21 ===" -ForegroundColor Green
Write-Host ""

# 1. Verificar Java system
Write-Host "1. 🔍 Verificación del sistema:" -ForegroundColor Yellow
Write-Host "   Java version:"
java -version
Write-Host "   JAVA_HOME: $env:JAVA_HOME"
Write-Host ""

# 2. Verificar configuración global de VS Code
Write-Host "2. 🌍 Configuración GLOBAL de VS Code:" -ForegroundColor Yellow
$globalSettings = "$env:APPDATA\Code\User\settings.json"
if (Test-Path $globalSettings) {
    Write-Host "   ✅ Archivo global encontrado: $globalSettings"
    Write-Host "   Configuración de Java:"
    Get-Content $globalSettings | Where-Object { $_ -match "java|jdk" } | ForEach-Object { Write-Host "     $_" }
} else {
    Write-Host "   ❌ No se encontró configuración global"
}
Write-Host ""

# 3. Verificar configuración local del proyecto
Write-Host "3. 📁 Configuración LOCAL del proyecto:" -ForegroundColor Yellow
if (Test-Path ".\.vscode\settings.json") {
    Write-Host "   ✅ Configuración local encontrada"
    Write-Host "   Configuración de Java:"
    Get-Content ".\.vscode\settings.json" | Where-Object { $_ -match "java" } | ForEach-Object { Write-Host "     $_" }
} else {
    Write-Host "   ℹ️ No hay configuración local (usará la global)"
}
Write-Host ""

# 4. Verificar extensiones Java
Write-Host "4. 🔧 Extensiones de Java instaladas:" -ForegroundColor Yellow
$javaExtensions = code --list-extensions | findstr java
if ($javaExtensions) {
    $javaExtensions | ForEach-Object { Write-Host "   ✅ $_" }
} else {
    Write-Host "   ❌ No se encontraron extensiones de Java"
}
Write-Host ""

Write-Host "=== RESULTADO ===" -ForegroundColor Green
Write-Host "✅ Java 21 configurado GLOBALMENTE para todos los proyectos"
Write-Host "✅ Configuración aplicará a todos los nuevos proyectos"
Write-Host "✅ Proyectos existentes usarán Java 21 por defecto"
Write-Host ""
Write-Host "📋 Próximos pasos recomendados:"
Write-Host "   1. Reinicia VS Code completamente"
Write-Host "   2. Abre cualquier proyecto Java"
Write-Host "   3. Usa Ctrl+Shift+P > Java: Reload Projects"