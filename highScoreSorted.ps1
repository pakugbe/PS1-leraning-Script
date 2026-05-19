<#
.SYNOPSIS
    Manage a game player's High Score list.

.DESCRIPTION
    Your task is to build a high-score component of the classic Frogger game, one of the highest selling and most addictive games of all time, and a classic of the arcade era.
    Your task is to write methods that return the highest score from the list, the last added score and the three highest scores.

.EXAMPLE
    $roster = [HighScores]::new(@(30, 50, 40, 90, 80))
    $roster.GetTopThree()
    return : @(90, 80, 50)
#>
function Get-HighScore {
    param (
        [Int64[]]$list
    )

    [Int64]$highScore = $list[0]
    for ($i = 0; $i -lt $list.length; $i++) {
        if ($list[$i] -gt $highScore ) {
            $highScore = $list[$i]
        }
    }
    return $highScore  
}
#Get-HighScore -list @(30, 60, 10, 100, 25)
 

function Get-LastScore {
    param (
        [Int32[]]$list
    )
    [int]$lastScore = ""
    for ($i = 0; $i -lt $list.Length; $i++) {
        $lastScore = $list[$i]
    }
    return $lastScore
    
}
#Get-LastScore -list @(30, 60, 10, 100, 25)

function Get-TopThreeScore {
    param (
        [Int32[]]$list
    )
    $topThreeScore = @()
    $sortedHighScore = Get-SortedHighScore -list $list
    for ($i = 0; $i -lt $sortedHighScore.length; $i++) {
        $topThreeScore += $sortedHighScore[$i]
        if ($topThreeScore.length -eq 3) {

            return $topThreeScore
        }
    }
    return $topThreeScore
   
}
Get-TopThreeScore -list @(5)

function Get-FirstThreeScore {
    param (
        [Int32[]]$list
    )
    $firstThreeScore = @()
    for ($i = 0; $i -lt $list.Length; $i++) {
        $firstThreeScore += $list[$i]
        if ($firstThreeScore.length -eq 3) {
            return $firstThreeScore 
        }   
    }
    return $firstThreeScore
}
#Get-FirstThreeScore -list @(20)

function Get-SortedHighScore {
    param (
        [Int64[]]$list
    )
    for ($i = 0; $i -lt $list.Length; $i++) {
        for ($j = $i + 1; $j -lt $list.Length; $j++) {
            [int]$temporary = 0
            if ($list[$i] -gt $list[$j]) {
                $temporary = $list[$i]
                $list[$i] = $list[$j]
                $list[$j] = $temporary
            }
        }
    }
    return $list
}
Get-SortedHighScore -list @(2, 7, 10, 6, 8, -2)














<# function Remove-itemFromlist$list {
    param (
        [Int64[]]$list,
        [int]$index
    )
    $removedItem = @()
    for ($i = 0; $i -lt $list.Count; $i++) {
        if ($index -ne $i) {
            $removedItem += $list[$i] 
        }
    }
    return $removedItem
    
} #>







