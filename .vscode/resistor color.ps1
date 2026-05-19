Function Get-Colors() {

    $listOfColors = @(
        "black",     
        "brown" ,   
        "red" ,      
        "orange" ,  
        "yellow" ,  
        "green",
        "blue"  ,  
        "violet" ,  
        "grey" ,   
        "white"     
    )
    Return $listOfColors

    
    throw "Please implement this function"
}

function Get-Tolerance() {
    $ToleranceBucket = @{
        "grey"   = "0.05%";
        "violet" = "0.1%";
        "blue"   = "0.25%";
        "green"  = "0.5%";
        "brown"  = "1%";
        "red"    = "2%";
        "gold"   = "5%";
        "silver" = "10%";
    }
    return $ToleranceBucket
    
}

Function Get-ColorCode() {

    [CmdletBinding()]
    Param(
        [string]$Color
    )

    $colors = Get-colors    
    for ($i = 0; $i -lt $colors.Count; $i++) {    
        if ($colors[$i] -eq $Color) {
            return $i
        }
    }
    throw "Please implement this function"
}

Function Get-ColorCodeValue() {

    [CmdletBinding()]
    Param(
        [string[]]$Colors
    )

    if ($Colors.Count -ge 1) {
        $ColorCode1 = Get-ColorCode -Color $Colors[0]    
    }
    if ($Colors.Count -ge 2) {
        $ColorCode2 = Get-ColorCode -Color $Colors[1]     
    }
    if ($Colors.Count -ge 5) {
        $ColorCode3 = Get-ColorCode -Color $Colors[2]
    }
    if ($Colors.Count -eq 1) {
        return $ColorCode1
    }
    if ($Colors.Count -eq 5) {
        $value = ($ColorCode1 * 100) + ($ColorCode2 * 10) + $ColorCode3
        return $value
    }
    else {
        $value = ($ColorCode1 * 10) + $ColorCode2
        return $value
    }
}

Function Get-Einheit() {

    [CmdletBinding()]
    Param(
        [decimal]$value
    )

    if ($value -ge 1000000000) {

        $calc = $value / 1000000000
        return "$calc gigaohms"
    }
    elseif ($value -ge 1000000) {
        $calc = $value / 1000000
        return "$calc megaohms"
    }
    elseif ($value -ge 1000) {  
        $calc = $value / 1000
        return "$calc kiloohms"   
    }
    else {
        return "$value ohms"
    }

    Throw "Please implement this function"
}



Function Get-ResistorLabel() {
    <#
    Get-ResistorLabel -Colors @("blue", "blue", "blue", "blue", "blue")
    Return: "666 megaohms ±0.25%"
     #>
    [CmdletBinding()]
    Param(
        [string[]]$Colors
    )
    $value = Get-ColorCodeValue -Colors $Colors
    $multiplier = Get-Multiplier -Colors $Colors
    $einheit = Get-Einheit -value ($value * $multiplier)
    $resistorLabel = $einheit
    $ToleranceBucket = Get-Tolerance 
    if ($Colors.Count -eq 4) {    
        $resistorLabel += " ±" + $ToleranceBucket[$Colors[3]]
        return $resistorLabel
    }
    elseif ($Colors.Count -eq 5) {    
        $resistorLabel += " ±" + $ToleranceBucket[$Colors[4]]
        return $resistorLabel
    }
    else {
        return $resistorLabel 
    } 
    Throw "Please implement this function"
}
Get-ResistorLabel -Colors @("black", "blue")

function Get-Multiplier() {
    [CmdletBinding()]
    Param(
        [string[]]$Colors
    )
    $multiplier = 0
    if ($Colors.Count -le 2) {
        $multiplier = 0
    }
    elseif (($Colors.count -eq 3) -or ( $Colors.count -eq 4)) {
        $multiplier = Get-ColorCode -Color $Colors[2]
    }
    elseif ($Colors.Count -eq 5) {
        $multiplier = Get-ColorCode -Color $Colors[3]
    }

    $value = 1
    for ($i = 0; $i -lt $multiplier; $i++) {
    
        $value = $value * 10
    }
    return $value
}
#Get-Multiplier -Colors @("red", "blue", "green", "red", "blue")

