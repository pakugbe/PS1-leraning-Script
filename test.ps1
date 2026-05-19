<# $a = 5
$b = 7
$bi = $a
$a = $b
$b = $bi
$a
$b #>

<# $number = 5
if ($number -eq 0) {
    Write-Host "Zero"
}
elseif ($number -eq 1) {
    Write-Host $number
}
elseif ($number -le 4 ) {
    Write-Host "it between 2 and 4"
}
else {
    write-host "$number is greater than 4"
}
 #>

<# $value = 0
switch ($value) {
    {$_ -eq 0} { Write-Host "Zero"; break }
    {$value -eq 1} { Write-Host $value; break}
    {$value -lt 4} {  Write-Host "it between 2 and 4" }
    Default {write-host "$number is greater than 4"}
} #>

<# 
while ($x -gt 0) {
    Write-Host $x
    $x = $x-1
}
 #>

$x = 15
<# do { Write-Host $x
    $x = $x-1
    
} while ($x -gt 0
    
) #>
<# for ($i = 3; $i -le 15; $i++) {
    write-host $i
}

while ($x -lt 20) {
    write-host $x
    $x = $x+2
    
} #>

<# for ($i = 1; $i -le $n; $i++) {
    $falkutat *= $i
}
write-host $falkutat #>

<# $n = 0
$falkutat = 1
$i = 1
<# while ($i -le $n) {
    $falkutat *= $i
    $i++  
}
write-host $falkutat #>
<# 
do { $falkutat *= $i
    $i++  
    
} while ($i -le $n)
    
write-host $falkutat #> #>

<# $name = @("Anna", "heike", "bernd", "Alexander", "praise", "Huyen") 
if($name.Length -gt 4){
    $endPoint = 4
}else {
    $endPoint = $name.length
}
for ($i = 0; $i -lt $endPoint; $i++) {
    if ($name[$i].ToLower().StartsWith("a") ) {
        Write-Host "name beginnt mit A: $($name[$i])"
    }
    if ($names[$i].Length -ge 5) {
        Write-Host "Langer name gefunden: $($name[$i])"
    }
     if ($name[$i].ToLower().Contains("e")) {
        Write-Host "name beginnt mit E: $($name[$i])"
    }   

}
 #>
 
for ($i = 1; $i -lt 6; $i++) { 
    $num = @()
    for ($j = 1; $j -lt 6; $j++) {
        $num += $i
    }
    Write-Host $num
}
"------------------------------------------------"
for ($i = 1; $i -lt 6; $i++) { 
    $num = @()
    for ($j = 1; $j -lt 6; $j++) {
        $num += $j
    }
    Write-Host $num
}
"------------------------------------------------"


    $num = @()
    for ($j = 1; $j -lt 6; $j++) {
        $num += $j 
        Write-Host $num     
    } 
       


 




