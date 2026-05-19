Function Get-BobResponse() {
    <#
    .SYNOPSIS
    Bob is a lackadaisical teenager. In conversation, his responses are very limited.
    
    .DESCRIPTION
    Bob is a lackadaisical teenager. In conversation, his responses are very limited.

    Bob answers 'Sure.' if you ask him a question.

    He answers 'Whoa, chill out!' if you yell at him.

    He answers 'Calm down, I know what I'm doing!' if you yell a question at him.

    He says 'Fine. Be that way!' if you address him without actually saying
    anything.

    He answers 'Whatever.' to anything else.
    
    .PARAMETER HeyBob
    The sentence you say to Bob.
    
    .EXAMPLE
    Get-BobResponse -HeyBob "Hi Bob"
    #>
    [CmdletBinding()]
    Param(
        [string]$HeyBob
    )
    $UpperCaseBob = $HeyBob.ToUpper()
    $QuestionMarkBob = $HeyBob.trim().EndsWith("?")

    
     if ($QuestionMarkBob -and $HeyBob -ceq $UpperCaseBob -and $HeyBob -match "[A-Z]"){
        return "Calm down, I know what I'm doing!"


        }elseif ([string]::IsNullOrWhiteSpace($HeyBob)) {
            return "Fine. Be that way!" 
            

        }elseif ($QuestionMarkBob){
            return "Sure."


        }elseif ($HeyBob -ceq $UpperCaseBob -and $HeyBob -match "[A-Z]") {
            return "Whoa, chill out!"
           
        
        }else{
            return "Whatever."
        }
    Throw "Please implement this function"
} Get-BobResponse -HeyBob   "Okay if like my  spacebar  quite a bit   ? "

                                