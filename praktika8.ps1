# Praktika 8: while tsükkel
# Kuvab "Notepad is running", kuni kõik Notepadi aknad on suletud

while (Get-Process Notepad -ErrorAction SilentlyContinue) {
    Write-Host "Notepad is running"
    Start-Sleep -Milliseconds 500
}

Write-Host "Notepad is closed" -ForegroundColor Green