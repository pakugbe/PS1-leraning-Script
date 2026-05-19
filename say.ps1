Function Invoke-Say() {
    <#
    .SYNOPSIS
    Given a number from 0 to 999,999,999,999, spell out that number in English.

    .DESCRIPTION
    Implement a program to convert a number in a specific range to a string of that number in English.

    .PARAMETER Number
    An int in the range of 0 - 999,999,999,999 to be converted into english words.

    .EXAMPLE
    Invoke-Say -Number 12345
    Returns: "twelve thousand three hundred forty-five"
    #>
    [CmdletBinding()]
    Param(
        [int64]$Number
    )
    if ($Number -lt 0) {
        Throw "*Cannot validate argument on parameter 'Number'*"
    }
    elseif ($Number -gt 999999999999 ) {
        Throw "*Cannot validate argument on parameter 'Number'*"
    }
    <#_______________________PEAK______________________________________________#>
    function Get-unitString {
        param (
            [Int]$num
        )
        $number1_19 = @{
           
            1  = "one"
            2  = "two"
            3  = "three"
            4  = "four"
            5  = "five"
            6  = "six"
            7  = "seven"
            8  = "eight"
            9  = "nine"
            10 = "ten"
            11 = "eleven"
            12 = "twelve"
            13 = "thirteen"
            14 = "fourteen"
            15 = "fifteen"
            16 = "sixteen"
            17 = "seventeen"
            18 = "eighteen"
            19 = "nineteen"    
        }
        return $number1_19.$num
    }
    function Get-restNumberString { 
        param (
            [Int]$num
        )
        $restnumber = @{
            2 = "twenty"
            3 = "thirty"
            4 = "forty"
            5 = "fifty"
            6 = "sixty"
            7 = "seventy"
            8 = "eighty"
            9 = "ninety"  
        }
        return $restnumber.$num
    }
    function Get-Tens {
        param (
            $stringNum
        )
        if ([int]$stringNum.Substring($i - 1, 1) -ge 2) {
            #looking at the second number
            $tensStr = Get-restNumberString $stringNum.Substring($i - 1, 1)
            $unitStr = Get-unitString $digit
            if ($digit -ne 0) {
                $TwoStrings = "$tensStr-$unitStr"
            }
            else {
                $TwoStrings = $tensStr
            }
            $result = $TwoStrings             
        }
        else {
            $tens = "$($stringNum.Substring($i-1, 1) + $char)"
            $int = [int]$tens
            $tens = Get-unitString $int
            $result = $tens
        }
        return $result  
    }
    if ($Number -eq 0) { return "zero" }
    $string = $Number.ToString()
    $split = @()
    for ($i = $string.Length; $i -ge 0; $i -= 3) {
        $split += $string.Substring($i - [Math]::Min(3, $i), [Math]::Min(3, $i))
    }
    $coun7 = 0
    $stringNumArray = @()
    foreach ($stringNum in $split) {
        if ($stringNum -ne "" -and ($null -ne $stringNum)) {
            for ($i = $stringNum.length - 1; $i -ge 0; $i--) {
                $char = $stringNum.Substring($i, 1)   
                $digit = [int]$char 
                $count = $stringNum.length - 1 - $i
                if ($count -eq 0) {
                    if ($stringNum.Length -ge 2) {
                        $tensStr = Get-Tens $stringNum
                        $result = $tensStr
                    }
                    else {
                        $unitStr = Get-unitString $digit
                        $result = $unitStr
                    }
                }
                if ($count -eq 2 -and $digit -gt 0) {
                    $String1 = Get-unitString $digit
                    $result = "$String1 hundred " + $result 
                }
            }
            if ($coun7 -eq 1 -and $null -ne $result) {
                $result = "$result thousand "
            }
            if ($coun7 -eq 2 -and $null -ne $result) {
                $result = "$result million "
            }
            if ($coun7 -eq 3) {
                $result = "$result billion "
            }
            $stringNumArray += $result
            $coun7++
        }
    }
    #$letternum = ""
    for ($i = $stringNumArray.Length - 1; $i -ge 0 ; $i--) {
        $letternum += $stringNumArray[$i] + " "
    }
    $letternum = $letternum.TrimEnd()
    return $letternum
    Throw "Please implement this function"
}
Invoke-Say -Number 94555




<#  100    = "hundred"
            1000       = "thousand"
            1000000    = "million"
            1000000000 = "billion" #> 
            
<#  $Number = $Number.ToString().ToCharArray()
    [array]::Reverse($Number)
    $Number = -join $Number
    $Number.GetType()
    $num = "6"
    [int]$num
    $num.GetType()
 #>

<# 
if ($Number -lt 20) {
    $result = Get-unitString $Number
    return $result
}

$str = "1"+"2"
[int]$int = $str
$int.GetType()
 #>



#     $N = $s.ToCharArray()
#     [array]::Reverse($N)
#     $reverseStr = -join $N
#     Write-Host $reverseStr

# for ($i = 0; $i -lt $reverseStr.Length; $i += 3) {
#     $re =  [Math]::Min(3, $reverseStr.Length - $i)
#     Write-Host $re
#     $split += $reverseStr.Substring($i, [Math]::Min(3, $reverseStr.Length - $i))

# }
<#  $reverseStr = "1245"
$split = @()
for ($i = $reverseStr.Length; $i -ge 0; $i -= 3) {
    $re = [Math]::Min(3, $i)
    Write-Host "$re and $i"
    $split += $reverseStr.Substring($i - [Math]::Min(3, $i), [Math]::Min(3, $i))
    Write-Host $split
}
foreach ($str in $split) {
    Write-Host $str
   
} #>
#Write-Host $split


 

