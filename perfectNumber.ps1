Function Invoke-PerfectNumbers() {
    <#
    .SYNOPSIS
    Determine if a number is perfect, abundant, or deficient based on Nicomachus' (60 - 120 CE) classification scheme for natural numbers.

    .DESCRIPTION
    Calculate the aliquot sum of a number: the sum of its positive divisors not including the number itself.
    Compare the sum to the original number.
    Determine the classification: perfect, abundant, or deficient.

    .PARAMETER Number
    The number to perform the classification on.

    .EXAMPLE
    Invoke-PerfectNumbers -Number 12
    #>
    [CmdletBinding()]
    Param(
        [Int64]$Number
    )
    if ($Number -le 0) {
        throw "error: Classification is only possible for positive integers."   
    }
    $divider = 1
    $factorSum = 0

    while ( $divider -lt $Number) {
         if ($Number % $divider -eq 0) {
            $factorSum = $factorSum + $divider
        }
        $divider++ 
    }
    switch ($Number) {
        $factorSum { return "perfect" }
        { $Number -lt $factorSum } { return "abundant" }
        Default { return "deficient" }
    }

    Throw "Please implement this function"
}
Invoke-PerfectNumbers -Number 1