Write-Host "========================================================" -ForegroundColor Cyan
Write-Host "      Starting Adaptive AI Tutor Desktop App...       " -ForegroundColor Cyan
Write-Host "========================================================" -ForegroundColor Cyan

if (-not $env:JAVA_HOME) {
    if (Test-Path "C:\Program Files\JetBrains\IntelliJ IDEA 2026.2\jbr") {
        $env:JAVA_HOME = "C:\Program Files\JetBrains\IntelliJ IDEA 2026.2\jbr"
    }
}

if ($env:JAVA_HOME) {
    $env:PATH = "$env:JAVA_HOME\bin;$env:PATH"
    Write-Host "Using Java: $env:JAVA_HOME" -ForegroundColor Green
}

mvn javafx:run

