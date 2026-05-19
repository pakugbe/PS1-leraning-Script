Function Get-LargestSeriesProduct() {
    <#
    .SYNOPSIS
    Get the largest product in a given span of long sequence of digits.
    
    .DESCRIPTION
    Given a string made up by number and a span lenght, find the largest product of all the number in that span.
    
    .PARAMETER Digits
    The string digits to be analyzed.

    .PARAMETER Span
    The lenght of the span.
    
    .EXAMPLE
    Get-LargestSeriesProduct -Digits "63915" -Span 3
    Return: 162
    #>
    [CmdletBinding()]
    Param(
        [string]$Digits,
        [int]$Span
    )
    if ($Span -gt $Digits.Length) {
        throw "span must be smaller than string length"
    }
    elseif ($Digits.Length -eq 0) {
        throw "span must be smaller than string length"
    }
    elseif ($Span -lt 0) {
        Throw "span must not be negative"
    }


    $Multiples = 1
    [Int[]]$num = @()
    $series = @()
    for ($i = 0; $i -lt $Digits.Length; $i++) {
        try {
            $num += $Digits.Substring($i, 1) 
        }
        catch {
            Throw "digits input must only contain digits"
        }

        
    }
    for ($i = 0; $i -lt $num.Length; $i++) {

        if (($i + $Span) -le ($num.Length)) {

            for ($j = $i; $j -lt $Span + $i; $j++) {
                $Multiples *= $num[$j]
            }
            $series += $Multiples
            $Multiples = 1
        } 
    }
    [int]$biggestNum = $series[0]
    for ($i = 0; $i -lt $series.length; $i++) {
        if ($series[$i] -gt $biggestNum ) {
            $biggestNum = $series[$i]

        }
        
    }
    return $biggestNum

    Throw "Please implement this function."
}
Get-LargestSeriesProduct -Digits "73167176531330624919225119674426574742355349194934" -Span 1



