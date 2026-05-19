class testCase 
{
    #create property
    [string]$testHandle

    #create propertsy and set a default value
    [string]$name = "Akugbe Praise"

    #create a property with a int
    $num = @(5,2,10,4,5,1,7,8)

    #funtion that returns a string
    [string]testURL()
    {
        $url = "http://twitter.com/$($this.testHandle)"
        return $url
    }
    [void]Opentest()
    {
        start-process $this.testURL()
    }

    #function that returns an interger
    [int] testNum()
    {
        $small = $this.num[7]
        foreach ($number in $this.num) 
        {
          if ($number -gt $small ) {
            $small = $number
          }  
        }
        return $small
    }
}
$case = [testCase]::new()
$case.testHandle = "ArcaneCode"
$case.testHandle
$case.name = "peak"
$case.name
$myTest = $case.testURL()
$myTest
$case.Opentest()
$case.testNum()


