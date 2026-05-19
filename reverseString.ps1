Function Get-ReverseString {

    [CmdletBinding()]
    Param(
        [Parameter(Position = 1, ValueFromPipeline = $true)]
        [string]$Forward
    )
    $reverseString = ""
    
    for ($i = $Forward.Length; $i -ge 0; $i--) {
        #Write-Host "i: $($i)"
        $reverseString += $Forward[$i]
        #Write-Host "reverseString: $($reverseString) "
    } 
    $result = $reverseString 

    if ($reverseString.Contains("p")) {
        $result = $result.Replace("p" , " PRAISE ")  # -> result =  Praise aeh
    }
    if ($reverseString.Contains("h")) {
        $result = $result.Replace("h" , " HUGYEN ") # result = Praise ae Huyen
    }
    if ($reverseString.Contains("m")) {
        $result = $result.Replace("m" , " MAX ") # result = sa max
    }
    if ($reverseString.Contains("s")) {
        $result = $result.Replace("s" , " STEFAN ") # result = stefan a max
    }
    if($result -eq ""){
        return $reverseString
    }
    return $result

    
    
    Throw "Please implement this function"
}
Get-ReverseString "emphasis" #->  stefan a Max  