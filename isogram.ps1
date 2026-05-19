Function Invoke-Isogram() {
    <#
    .SYNOPSIS
    Determine if a word or phrase is an isogram.
    
    .DESCRIPTION
    An isogram (also known as a "nonpattern word") is a word or phrase without a repeating letter,
    however spaces and hyphens are allowed to appear multiple times.
    
    .PARAMETER Phrase
    The phrase to check if it is an isogram.
    
    .EXAMPLE
    Invoke-Isogram -Phrase "isogram"
    
    Returns: $true
    #>
    [CmdletBinding()]
    Param(
        [string]$Phrase
    )
    $alphabet = @("a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z")
    $letterList = @(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)

    for ($i = 0; $i -le $Phrase.Length; $i++) {
        for ($j = 0; $j -lt $alphabet.Count; $j++) {
            if ($Phrase[$i] -eq $alphabet[$j]) {
                if ($letterList[$j] -eq 1) {
                    return $false
                }
                else {
                    $letterList[$j] += 1
                }
                
            }
         
        }
   
    } 
    return $true

    Throw "Please implement this function"
}
Invoke-Isogram -Phrase "Anzahl"
