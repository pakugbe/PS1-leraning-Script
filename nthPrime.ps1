Function Get-NthPrime() {
    <#  
    .SYNOPSIS
    Given a number n, determine what the nth prime is.

    .DESCRIPTION
    By listing the first six prime numbers: 2, 3, 5, 7, 11, and 13, we can see that the 6th prime is 13.

    .PARAMETER Number
    The number of the prime to return.

    .EXAMPLE
    Get-NthPrime -Number 5
     #>
    [CmdletBinding()]
    Param(
        [Int64]$Number
    )
    if($Number -eq 0){
        throw "error: there is no zeroth prime"
    }
    function isPrime() {
        Param(
            [Int64]$primeCandidate
        )
        for ($i = 2; $i -le [math]::sqrt($primeCandidate); $i++) {
            if ($primeCandidate % $i -eq 0) {
                return $false
            }
        }
        return $true
    }

    
    $primeCandidate = 2
    $primeNum = @()
    while ($primeNum.Count -lt $Number) {
        if (isPrime -primeCandidate $primeCandidate) {
            $primeNum = $primeNum + $primeCandidate
        }
        $primeCandidate++

    }
    return $primeNum[$Number-1]


    throw "Please implement this function"
}
$startTime = Get-Date
Get-NthPrime -Number 5
$endTime = Get-Date

Write-host "$($endTime - $startTime)"