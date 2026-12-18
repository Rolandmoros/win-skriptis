# Praktika 6: CSV import, kooliastme maaramine ja eksport
# Junior School = vanus 4-10, Senior School = vanus 11-17

$csv = Import-Csv "$PSScriptRoot\opilased.csv"

$result = @()

foreach ($c in $csv) {
    $school = $null

    if ([int]$c.Age -ge 4 -and [int]$c.Age -le 10) {
        $school = "Junior"
    }
    elseif ([int]$c.Age -ge 11 -and [int]$c.Age -le 17) {
        $school = "Senior"
    }
    else {
        $school = "Unknown"
    }

    $temp = [PSCustomObject]@{
        Name   = $c.Name
        School = $school
    }
    $result += $temp
}

$result

$result | Export-Csv "$PSScriptRoot\tulemus.csv" -NoTypeInformation
Write-Host "Tulemus salvestatud: $PSScriptRoot\tulemus.csv" -ForegroundColor Green