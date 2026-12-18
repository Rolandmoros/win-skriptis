# Praktika 7: 20 opilast jagatakse juhuslikult nelja rühma

$groups = @("Red","Green","Yellow","Blue")
$result = @()

for ($i = 1; $i -le 20; $i++) {
    $g = Get-Random -InputObject $groups

    $temp = [PSCustomObject]@{
        RollNumber = $i
        Group      = $g
    }
    $result += $temp
}

$result