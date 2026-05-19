function Test-LeapYear {
    <#
    .SYNOPSIS
    Given a year, report if it is a leap year.
    
    .DESCRIPTION
    Calculate whether the supplied year is a leap year. A leap year is determined from the following
    calculation:

    on every year that is evenly divisible by 4
    except every year that is evenly divisible by 100
    unless the year is also evenly divisible by 400
    
    .PARAMETER year
    The year to test
    
    .EXAMPLE
    Test-LeapYear -year 2018

    Returns false

    .EXAMPLE
    Test-LeapYear -year 2020

    Returns True
    #>
    param( [long]$year )


    if (($year % 4 -eq 0) -and ($year % 100 -ne 0)) {
        return "$year is a leapyear"
    }
    elseif ($year % 400 -eq 0) {
        return "$year is a leapyear"
    }
    else {
        return "$year is not a leapyear"
    }
    Throw "Please implement this function"
}
while (($leapYear = Read-Host "know your leapyear") -eq $leapYear ) {
    if ($leapYear -imatch "[A-z]") {
        break
    }
    Test-LeapYear -year $leapYear
}



 
