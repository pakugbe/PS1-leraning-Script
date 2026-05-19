Function Get-SquareOfSum() {
    <#
    .SYNOPSIS
    Get the square of sum of a number.

    .DESCRIPTION
    Given a number, return the square of sum of all numbers up to and including that number.

    .PARAMETER Number
    The number to calculate the square of sum.
    
    .EXAMPLE
    Get-SquareOfSum -Number 12
    #>
    [CmdletBinding()]
    Param(
        [Int64]$Number
    )
    $sum = 0
    for ($i = 0; $i -le $Number; $i++) {
        $sum = $sum + $i
    }
    $powerTo = [System.Math]::Pow($sum, 2)
    return $powerTo
    throw "Please implement this function"
}
#Get-SquareOfSum -Number 5

Function Get-SumOfSquares() {
    <#
    .SYNOPSIS
    Get the sum of squares of a number.

    .DESCRIPTION
    Given a number, return the sum of squares of all numbers up to and including that number.

    .PARAMETER Number
    The number to calculate the sum of squares.

    .EXAMPLE
    Get-SumOfSquares -Number 12
    #>
    [CmdletBinding()]
    Param(
        [Int64]$Number
    )
    $sumOfSquares = 0
    for ($i = 0; $i -le $Number; $i++) {
        $powerTo = [math]::Pow($i, 2)
        $sumOfSquares = $sumOfSquares + $powerTo
    }
    return $sumOfSquares

    throw "Please implement this function"
}
#Get-SumOfSquares -Number 5

Function Get-DifferenceOfSquares() {
    <#
    .SYNOPSIS
    Get the difference of squares of a number.

    .DESCRIPTION
    Given a number, return the difference of squares of all numbers up to and including that number.

    .PARAMETER Number
    The number to calculate the difference of squares.

    .EXAMPLE
    Get-DifferenceOfSquares -Number 12
    #>
    [CmdletBinding()]
    Param(
        [Int64]$Number
    )
    $squareOfSum = Get-SquareOfSum -Number $Number
    $sumOfSquares = Get-SumOfSquares -Number $Number

    $difference = $squareOfSum - $sumOfSquares
    return $difference

    throw "Please implement this function"
}
#Get-DifferenceOfSquares -Number 5



