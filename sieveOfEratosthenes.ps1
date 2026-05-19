$startTime = Get-Date
$n = 10
if ($n -le 1) { return $false }

$array = @()
$arrayValue = @()
for ($i = 0; $i -lt $n; $i++) {
    $array = $array + $true   
}

    for ($i = 2; $i -lt [Math]::Sqrt($array.Count); $i++) {
        if ($array[$i] -eq $true) {
            for ($j = $i * $i; $j -lt $array.Count; $j = $j + $i) {
                $array[$j] = $false 
            }
        }
    }
$endTime = Get-Date
for ($i = 2; $i -lt $array.Count; $i++) {
    if ($array[$i] -eq $true) {
        $arrayValue = $arrayValue + $i
    }
}
Write-Host $arrayValue

Write-host "$($endTime - $startTime)"