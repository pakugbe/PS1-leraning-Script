
function isPalindrome {
    param (
        [string]$Number
    )
    $NumberRE = $Number.ToCharArray()
    [array]::Reverse($NumberRE)
    $reverseNumber = -join $NumberRE
    #return $reverseNumber
    return ($reverseNumber -eq $Number)
       
}
#isPalindrome -Number "111"
Function Get-Products() {
    <#
    .SYNOPSIS
    Detect palindrome products in a given range.

    .DESCRIPTION
    A palindromic number is a number that remains the same when its digits are reversed.
    For example, `121` is a palindromic number but `112` is not.

    Given a range of numbers, find the largest and smallest palindromes which
    are products of two numbers within that range.

    Your solution should return the largest and smallest palindromes, along with the factors of each within the range.
    If the largest or smallest palindrome has more than one pair of factors within the range, then return all the pairs.

    .PARAMETER Min
    The minimum value of the range to find palindrome products.
    Min can't be larger than Max.
    
    .PARAMETER Max
    The maximum value of the range to find palindrome products.
    Max can't be smaller than Min. Parameter contrainst should be placed on this parameter.

    .PARAMETER Largest
    A switch parameter, present to return the largest palindrome.
    If not present then default behavior of the function should be return the smallest palindrome.

    .EXAMPLE
    Get-Products -Min 1 -Max 9
    Returns : @{ Value = 1; Products = @( @(1, 1)) }

    Get-Products -Min 1 -Max 9 -Largest
    Returns : @{ Value = 9; Products = @( @(1, 9), @(3, 3)) }
    #>
    [CmdletBinding()]
    Param(
        [int]$Min,
        [int]$Max,
        [switch]$Largest                                                       
    )

    $range = @($Min..$Max)
    $palindromeNum = @{}
    $smallestKey = $Max * $Max
    $biggestKey = $Min * $Min
    for ($i = 0; $i -lt $range.Length; $i++) {
        for ($j = $i; $j -lt $range.Length; $j++) {
            $product = ($range[$i] * $range[$j])
            if (isPalindrome -Number $product) {
                $factors = @($range[$i], $range[$j])
                
                if ($palindromeNum.ContainsKey($product)) {
                    $currentValue = $palindromeNum[$product]
                    $currentValue.Add(@($factors)) | Out-Null
                    $palindromeNum[$product] = $currentValue
                    
                }
                else {
                    [System.Collections.ArrayList]$Temp = @()
                    $Temp.Add(@($factors)) | Out-Null
                    $palindromeNum.Add($product, $Temp)
                   
                    #looking for biggestKey and Smallkey
                    if ($product -gt $biggestKey) {
                        $biggestKey = $product  
                    }
                    if ($product -lt $smallestKey){
                        $smallestKey = $product
                    }
                }        

            }
        }
    
    }
    if ($Largest) {
        $result = @{ Value = $biggestKey ; Products = $palindromeNum[$biggestKey] }
    }
    else {
        $result = @{ Value = $smallestKey ; Products = $palindromeNum[$smallestKey] }

    }

    return $result
    


    Throw "Please implement this function"

}
Get-Products -Min 1 -Max 3 -Largest




<# $result = @{}
$result.Add("peak",10)
$result.Add("max",1)
$result.Add("cohl",17)
$result.Add("pohl",12)
$result.Item("max")
$result.Add("maxim", 1)
$result.Remove("max")
$result.Item("maxim") = 5
$result.Values
$result.Keys



$value2 = @(@(5,6))
$value = 6
$want = @{}
$want.Add("Value =", $value)
$want.Add("product =",$value2)
$want
$want.Keys
$want.Values


 #>



#bubble sort
<# $array = @(50, 1, 20, 5, 100, 10)
for ($i = 0; $i -lt $array.Count; $i++) {
    for ($j = $i + 1; $j -lt $array.Count; $j++) {
        $Temp = 0
        if ($array[$i] -gt $array[$j]) {
            $Temp = $array[$i]
            $array[$i] = $array[$j]
            $array[$j] = $Temp 
        }
    }
}
Write-Host $array #>


<#     for ($i = 0; $i -lt $productRange.Length; $i++) {
        if (isPalindrome -Number $productRange[$i]) {
            $palindromeNum += $productRange[$i] 
        }  #> 
<# [System.Collections.ArrayList]$array = @()
$inarray1 = @(1,2)
$inArray2 = @(2,3)
$array.Add($inarray1)
$array.Add($inArray2)
Write-Output $array #>



<# $text = "peak"
$text = $text.ToCharArray()
[array]::Reverse($text)
-join $text 
 #>