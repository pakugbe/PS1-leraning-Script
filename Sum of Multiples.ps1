Function Get-SumOfMultiples {
    <#
    .SYNOPSIS
    Given a number, find the sum of all the unique multiples of particular numbers up to
    but not including that number.

    .DESCRIPTION
    If we list all the natural numbers below 20 that are multiples of 3 or 5,
    we get 3, 5, 6, 9, 10, 12, 15, and 18.

    .PARAMETER Multiples
    An array of the factors 

    .PARAMETER Limit
    The value BELOW which we test for

    .EXAMPLE
    Get-SumOfMultiples -Multiples @(3, 5) -Limit 10
    
    Returns 23
    #>
    [CmdletBinding()]
    Param(
        [int[]]$Multiples,
        [int]$Limit
    )
    $multi = @(0)
    $filteredArray = @()
    for ($i = 0; $i -lt $Multiples.count; $i++) {
        for ($j = 1; $j * $Multiples[$i] -lt $Limit; $j++) {
            $multi += $j * $Multiples[$i]
            #Throw "Please implement this function"
        }     
    }#return $multi
  
    if ($multi.count -le 1) {
        return $multi
    }
    else {
        for ($k = 0; $k -lt $multi.Count; $k++) {
            for ($l = $k + 1; $l -lt $multi.Count; $l++) {
                if ($multi[$k] -ne $multi[$l]) {
                    $isDuplicate = $false
                }
                else {
                    $isDuplicate = $true
                    break
                }  
            }
            if ($isDuplicate -eq $false) {
                $filteredArray += $multi[$k]
            }  
        }
        $sum = 0
        for ($i = 0; $i -lt $filteredArray.Count; $i++) {
            $sum += $filteredArray[$i]
        }
        return $sum
    }
}
Get-SumOfMultiples -Multiples @(3, 2 ) -Limit 10
    
    
    
    

