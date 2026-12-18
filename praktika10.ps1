# Praktika 10: do until tsykkel
# Sama mis praktika 9, aga kasutab do until
# Kuvab "Notepad is running" iga sekundi tagant, kuni Notepad on lahti
# Lopus naitab, mitu korda teade kuvati

$count = 0

do {
    $np = Get-Process Notepad -ErrorAction SilentlyContinue

    if ($np) {
        Write-Host "Notepad is running"
        Start-Sleep -Seconds 1
        $count++
    }
} until (-not $np)

Write-Host "Teade kuvati $count korda" -ForegroundColor Green