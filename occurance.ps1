Function Get-occurance {

   [CmdletBinding()]
   Param([string]$textNo
   )

   $alphabet = @("a", "b", "c", "d", "e", "f", "g", "h", "i", "j", "k", "l", "m", "n", "o", "p", "q", "r", "s", "t", "u", "v", "w", "x", "y", "z")
   $letterList = @(0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0)

   for ($i = 0; $i -le $textNo.Length; $i++) {
      for ($j = 0; $j -lt $alphabet.Count; $j++) {
         if ($textNo[$i] -eq $alphabet[$j]){
            $letterList[$j] += 1
         }
         
      }
   }
   for ($i = 0; $i -lt $alphabet.Count; $i++) {
      if($letterList[$i] -gt 1){
         return $false
      #  Write-Host "$($alphabet[$i]) = $($letterList[$i]) "
      }
      else {
         $true
      }
      
   }

   # $num = 15
   # for ($i = 1; $i -le $num; $i++) {
   #    Write-Host $i -ForegroundColor$num[$i]
   # }
   

}
$checkLetterOccurance = Read-Host "know number occurance in word"
Get-occurance -textNo $checkLetterOccurance

