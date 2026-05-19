
function write-array {
    param (
        $2DArray
    )
    for ($i = 0; $i -lt [Math]::Sqrt($2DArray.Length); $i++) {
        for ($j = 0; $j -lt [Math]::Sqrt($2DArray.Length); $j++) {
            Write-Host "$($2DArray[$i,$j]) " -NoNewline
        }
        Write-Host ""
    }
}

function write-ArrayInArraylist {
    param (
        $array
    )
    [System.Collections.ArrayList]$arrayList = @()

    for ($i = 0; $i -lt [Math]::Sqrt($array.Length); $i++) {
        $newArray = @()
        for ($j = 0; $j -lt [Math]::Sqrt($array.Length); $j++) {
            $newArray += $array[$i, $j]  
        }
        $arrayList.Add($newArray)
    } 
    return $arrayList
}
Function Get-SpiralMatrix() {
    <#
    .SYNOPSIS
    Implement a function to generate a spiral matrix.

    .DESCRIPTION
    Given the size, return a square matrix of numbers in spiral order.
    The matrix should be filled with natural numbers, starting from 1 in the top-left corner, increasing in an inward, clockwise spiral order

    .PARAMETER Size
    Size of the matrix.

    .EXAMPLE
    Get-SpiralMatrix -Size 2
    Return: @(
        @(1,2),
        @(4,3)
    )
    #>
    [CmdletBinding()]
    Param(
        [int]$Size
    )


    $topStartWall = 0
    $bottomEndWall = $Size - 1
    $leftStartWall = 0
    $rightEndWall = $Size - 1 

    $start = 1
    $MaxEnd = $Size * $Size

    $spiralMatrixArray = (New-Object 'int[,]' $Size, $Size)

  
    while ($start -le $MaxEnd) {
        
        for ($a = $topStartWall; $a -le $rightEndWall; $a++) {
            $spiralMatrixArray[$topStartwall, $a] = $start
            $start++
        }
        $topStartwall++
        
        for ($b = $topStartWall; $b -le $bottomEndWall; $b++) {
            $spiralMatrixArray[$b, $rightEndWall] = $start
            $start++
        }
        $rightEndWall--
       
        for ($c = $rightEndWall; $c -ge $leftStartWall; $c--) {
            $spiralMatrixArray[$bottomEndWall, $c] = $start
            $start++
        }
        $bottomEndWall--

        for ($d = $bottomEndWall; $d -ge $topStartWall; $d--) {
            $spiralMatrixArray[$d, $leftStartWall] = $start
            $start++
        }
        $leftStartWall++
        
    }
    write-array $spiralMatrixArray
    $array = write-ArrayInArraylist $spiralMatrixArray
    return $array


    Throw "Please implement this function"
}
Get-SpiralMatrix -Size 5
 



<# $b = (New-Object 'int[,]' 2,2)
$b[0,0] = 10
$b[0,1] = 20
$b[1,0] = 30
$b[1,1] = 40
write-array $b #>


<# $Marshmallows = @(("Pink", "Yellow", "Orange", "Green", "Blue"),
    ("Hearts", "Stars", "Moons", "Clovers", "Diamonds"))
$Marshmallows[1][2]
for ($i = 0; $i -lt $Marshmallows.Length; $i++) {
    
}
$Marshmallows[0]

$num = 3
$elementArray = @()
[System.Collections.ArrayList]$2DArray = @() 
for ($i = 1; $i -lt $num + 1; $i++) {
    
    $elementArray += 0
}

for ($i = 0; $i -lt $num; $i++) {
    
    $2DArray.Add($elementArray)
}
Write-Host $2DArray
$2DArray.Count
 #>



 
