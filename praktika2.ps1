# Praktika 2: hashtable
# Hashtable 3 = DaysWorked * SalaryPerDay

$hash1 = @{ Name = "John","Joe","Mary"; DaysWorked = 12,20,18 }
$hash2 = @{ Name = "John","Joe","Mary"; SalaryPerDay = 100,120,150 }

$salary = @()
for ($i = 0; $i -lt $hash1.Name.Count; $i++) {
    $salary += $hash1.DaysWorked[$i] * $hash2.SalaryPerDay[$i]
}

$hash3 = @{ Name = $hash1.Name; Salary = $salary }

for ($i = 0; $i -lt $hash3.Name.Count; $i++) {
    Write-Host ($hash3.Name[$i] + " : " + $hash3.Salary[$i])
}