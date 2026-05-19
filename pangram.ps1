# for ($n = 1; $n -le 100; $n++){
#     if ($n % 3 -eq 0 -and $n % 5 -eq 0) {
#        Write-Host "FIZZBUZZ"
#     }elseif ($n % 3 -eq 0) {
#         Write-Host "FIZZ"
#     }elseif ($n % 5 -eq 0){
#         Write-Host "BUZZ"
#     }else{
#         Write-Host $n
#     }
    
# }


Function Invoke-Panagram() {
    <#
    .SYNOPSIS
    Determine if a sentence is a pangram.
    
    .DESCRIPTION
    A pangram is a sentence using every letter of the alphabet at least once.
    
    .PARAMETER Sentence
    The sentence to check
    
    .EXAMPLE
    Invoke-Panagram -Sentence "The quick brown fox jumps over the lazy dog"
    
    Returns: $true
    #>
    [CmdletBinding()]
    Param(
        [string]$Sentence
    )
    $alphabet = @("a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z")
    $bucketlist = @()

    foreach ($letter in $alphabet) {
        if ($Sentence.ToLower().Contains($letter)) {
            $bucketlist += $letter 
        }  
    }

    if ($bucketlist.Count -eq $alphabet.Count) {
        return $true

    }
    else {
        return $false
    }


     
 
    Throw "Please implement this function"
}Invoke-Panagram -Sentence "`"Five quacking Zephyrs jolt my wax bed.`""