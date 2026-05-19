Function Invoke-Keep() {
    <#
    .SYNOPSIS
    Implement the keep operation on collections.
    
    .DESCRIPTION
    Given an array, apply the predicate on each element and return an array of elements where the predicate is true.

    .PARAMETER Data
    Collection of data to filter through.

    .PARAMETER Predicate
    The predicate to operate on the data.
    
    .EXAMPLE
    $IsNegative = { param($num) $num -lt 0 }
    Invoke-Keep -Data @(0, -2, 4, 8, -16) -Predicate $IsNegative
    Return: @(-2, -16)
    #>
    [CmdletBinding()]
    Param(
        [Object[]]$Data,
        [ScriptBlock]$Predicate
    )
    $keepList = @()

    for ($i = 0; $i -le $Data.Count; $i++) {
        if ($Data[$i] % 2 -eq 0) {
            $keepList += $Data[$i]
            
        }
        
    }
    return $keepList

    <#
    $keeplist = object[$Data.length]
    $count = 0

    for ($i = 0; $i -le $Data.Count; $i++) {
        if ($Data[$i] % 2 -eq 0) {
            $keeplist[$count] = $Data[$i]
            $count++ # Count = count + 1
        }
        
    }
    return $keeplist
    
    #>

    Throw "Please implement this function"
}


Function Invoke-Discard() {
    <#
    .SYNOPSIS
    Implement the discard operation on collections.
    
    .DESCRIPTION
    Given an array, apply the predicate on each element and return an array of elements where the predicate is false.

    .PARAMETER Data
    Collection of data to filter through.

    .PARAMETER Predicate
    The predicate to operate on the data.

    .EXAMPLE
    $IsNegative = { param($num) $num -lt 0 }
    Invoke-Discard -Data @(0, -2, 4, 8, -16) -Predicate $IsNegative
    Return: @(0, 4, 8)
    #>
    [CmdletBinding()]
    Param(
        [Object[]]$Data,
        [ScriptBlock]$Predicate
    )
          $discardList = @()

    for ($i = 0; $i -le $Data.Count; $i++) {
        if ($Data[$i] % 2 -gt 0) {
            $discardList += $Data[$i]
            
        }
        
    }
    return $discardList

        Throw "Please implement this function"
    }
    Invoke-Discard -Data @(0, -2, 5, 9, -16)

    