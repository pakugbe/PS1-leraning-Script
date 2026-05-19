function decideWithIf {
    param (
        [Int]$value
    )
    if ($value -eq 1) {
        return $true
    }

    if ($value -eq 2) {
        return $true
    }

    if ($value -eq 3) {
        return $true
    }
    return $false

    
}
# $test = decidewithif -value 8
# $test
$testValue = @(2, 3, 4, 23, 1, 54) # bei false gibt die Zahl und bei true true + zahl
# foreach ($value in $testValue) {
#     $result = decidewithswitch -value $value

#     if ($result -eq $false) {
#         Write-Host $value
#     }
#     else {
#         Write-Host "$($true) $($value)"
#     }

# }

<# for ($i = 0; $i -lt $testValue.Count; $i++) {
    $value = $testValue[$i]
    $result = decideWithIf -value $value

    if ($result -eq $false) {
        Write-Host $value
    }
    else {
        Write-Host "$($true) $($value)"
    } 
    
} #>

# $i = 0 

# while ($i -lt $testValue.Count) {
#     $value = $testValue[$i]
#     $i++
#   $result = decideWithIf -value $value

#     if ($result -eq $false) {
#         Write-Host $value
#     }
#     else {
#         Write-Host "$($true) $($value)"
#     } 
# }




function decidewithswitch {
    param (
        [Int]$value
    )
    switch ($value) {
        { $value -eq 1 } { return $true }
        { $value -eq 2 } { return $true }
        { $value -eq 3 } { return $true }
        <#  "1" { $true 
            Write-Host "test"}
        "2" { $true}
        "3" { $true
        Write-Host "test"} #>
        Default { return $false }
    }

    
    
}
#decidewithswitch -value 3

function FillArrayIndexwithFor {
    param (
        [int]$laengeArray
    ) 
    $array1 = @()
    for ($i = 0; $i -lt $laengeArray; $i++) {
        $array1 += $i  
     
    }
    return $array1
    
}

function FillArrayIndexwithFor {
    param (
        [int[]]$arrayparameter
    ) 
    $array1 = @()
    for ($i = 0; $i -lt $arrayparameter.Length; $i++) {
        $array1 += $i 
     
    }
    return $array1
    
}

function FillArrayIndexwithForeach {
    param (
        [int[]]$arrayparameter
    )
    $array = @()
    $i = 0
    foreach ($item in $arrayparameter) {
        $array += $i
        $i += 1

    }
    return $array
}

#$arrayTest = @(1, 0, 0, 0) #-> neues Array = 0,1,2,3 
#$arrayTest = FillArrayIndexwithForeach -arrayparameter $arrayTest
#$arrayTest

<# function FillArrayIndexwithWhile {
    param (
        [int]$laengearray
    )
    $array0 = @()
    $i = 0
    while ($i -lt $laengearray) {
        $array0 += $i
        $i++
        
    }
    return $array0
    
}
FillArrayIndexwithWhile -arrayparameter 4    
#>


<# ToDo:
function FillArrayIndexwithWhile {
    param (
        [int[]]$arrayparameter
    )
    $array0 = @()
    $i = 0
    while ($i -lt $arrayparameter) {
        $array0 += $i
        $i++
        
    }
    return $array0
    
} #>
#FillArrayIndexwithWhile -arrayparameter $arrayTest



<# $value = Read-Host "know the numbers in the box"
switch ($value) {
    {1 -lt $value} { "$value is in the box" }
    {2 -lt $value} { "$value is in the box"   }
    3 { "$value is in the box" ; continue }
    4 { "$value is in the box"; continue }
    5 { "$value is in the box" ; continue }
    Default { "$value is not in the box" }
}
write-host $value #>

<# function fillArrayReverseIndexWithFor {
    param (
        [int]$arrayLaenge
    )
    $arrayReeverse = @()
    for ($i = $arrayLaenge-1;  $i -ge 0; $i--) {
        $arrayReeverse += $i
       
    }
      write-host $arrayReeverse
} #>

<# function fillArrayReverseIndexWithFor {
    param (
        [int[]]$arrayparameter
    )
    $arrayReeverse = @()
    for ($i = $arrayparameter.Length - 1; $i -ge 0; $i--) {
        $arrayReeverse += $i
       
    }
    Return $arrayReeverse
}
 #>


function fillArrayReverseIndexWithwhile {
    param (
        [int[]]$arrayparameter
    )
    $arrayreverse = @()
    $i = $arrayparameter.Length - 1

    while ($i -ge 0) {
        $arrayreverse += $i
        $i -= 1
    }
    return $arrayreverse
}

<#  $arrayTest = @(1, 0, 0, 0) #-> neues Array = 0,1,2,3 
$arrayTest = fillArrayReverseIndexWithwhile -arrayparameter $arrayTest
$arrayTest 
 #>

function computeArraySumWithFor {
    param (
        [int[]]$arrayNumber
    )
    $result = 0
    for ($i = 0; $i -lt $arrayNumber.count; $i++) {
        # Write-Host $arrayNumber[$i]
        #$arrayNumber[0]
        $result += $arrayNumber[$i]
    }
    return $result
    
}
computeArraySumWithFor -arrayNumber @(1, 2, 3)


function computeArraySumWithWhile {
    param (
        [int[]]$arrayNumber
    )
    $i = 0
    $result = 0
    while ($i -lt $arrayNumber.Count) {
        $result += $arrayNumber[$i]
        $i++
        
    }
    return $result
   
}
computeArraySumWithWhile -arrayNumber @(1, 2, 5)


function computeArraySumWithForeach {
    param (
        [int[]]$arrayNumber
    )
    
    $result = 0

    foreach ($number in $arrayNumber) {
        $result += $number
        #write-host $result
    }
       

    return $result
}
computeArraySumWithForeach -arrayNumber @(1, 2, 3)


