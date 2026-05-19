##Aufgabe 1 b) gebe ein neues Array aus, dass den Wert Value in das Array hinzufügt
 
<# function addIntValue {
    param(
        [int[]]$array,
        [int] $value
    )
    $arraySum = @()

    for ($i = 0; $i -lt $array.Count; $i++) {
        $arraySum += $array[$i]
    }
    $arraySum += $value
    Return $arraySum

 
}
    $array1 = @(1, 45, 677, 43, 223)
$value = 17
$addint = addIntValue -array $array1 -value $value
$addArray = addArrayinArray -array $array1 -array2 $array2

  #>
 
##Aufgabe 1 c) erstelle ein neues Array, dass Elemente der beiden Arrays enthält

<# function addArrayinArray {
    param(
        [int[]]$array,
        [int[]] $array2
    )
    $arraySum = @()
   
    for ($i = 0; $i -lt $array.Count; $i++) {
        $arraySum += $array[$i]
    }

    for ($i = 0; $i -lt $array2.Count; $i++) {
       $arraySum += $array2[$i]
    }
    return $arraySum
 
} 

$array1 = @(1, 45, 677, 43, 223)
$array2 = @(67, 454, 35, 76, 454, 4)
#$array3 = @()
$addArray = addArrayinArray -array $array1 -array2 $array2
Write-Host "Array and a Array-> New Array: $($addArray)"

#>


##Aufgabe 1 d) kleinster Wert in Array suchen

function smallestValue {
    param(
        [int[]]$array
    )
    [int]$littleNum = $array[0]
    for ($i = 0; $i -lt $array.Count; $i++) {
        if ($array[$i] -lt $littleNum) {
            $littleNum = $array[$i]
        }
    }
    Return $littleNum
 
}

#$array1 = @(132, 1, 45, 677, 8 , 223)
$array1 = @(67, 454, 35, 76, 454, 4)
#$array2 = @(67, 454, 35, 76, 454, 4)
 
 
$smallestValue = smallestValue -array $array1 
Write-Host "smallestValue: $($smallestValue)"

##Aufgabe 1 e) größter Wert in Array suchen

function greatestValue {
    param(
        [int[]]$array
    )
    [int]$biggestNum = $array[0]
    for ($i = 0; $i -lt $array.Count; $i++) {
        if ($array[$i] -gt $biggestNum ) {
            $biggestNum = $array[$i]

        }
        
    }
    return $biggestNum
 
}
$array1 = @(2, 3, 5, 6)
$greatestValue = greatestValue -array $array1 
Write-Host "greatestValue: $($greatestValue)"
 
##Aufgabe 1e) soll ein Array übergeben, dass alle Werte enthält die größer sind als der Schwellen Wert Value

function compareValues {
    param(
        [int[]]$array,
        [int] $value
    )
    $comparedValue = @()
    for ($i = 0; $i -lt $array.Count; $i++) {
        if ($value -lt $array[$i]) {
            $comparedValue += $array[$i]
        }
    }
    return $comparedValue

 
}
$array1 = @(1, 45, 677, 43, 223)
$value = 17
$comparison = compareValues -array $array1 -value $value
Write-Host "Values: $($comparison)"
 



#$array1 = @(1, 45, 677, 43, 223)
#$value = 17
#$string = "123test"
 
#$array2 = @(67, 454, 35, 76, 454, 4)
#$array3 = @()
 
 
#$addint = addIntValue -array $array1 -value $value
#$addArray = addArrayinArray -array $array1 -array2 $array2
 
#$smallestValue = smallestValue -array $array1 
#$greatestValue = greatestValue -array $array2
# $greatestValue2 = greatestValue -array $array3
 
 
# $comparison = compareValues -array $array1 -value $value
# $comparison2 = compareValues -array $array1 -value $value
 
 
#Write-Host "Array and a value-> New Array: $($addint)"
 
#Write-Host "Array and a Array-> New Array: $($addArray)"
#Write-Host "smallestValue: $($smallestValue)"
#Write-Host "greatest Value in Array: $($greatestValue)"
#Write-Host "greatest Value in Array: $($greatestValue2)"
 
#Write-Host "compare-> New Array: $($addArray)"