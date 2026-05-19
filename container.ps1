

$containerName = 'kap'
$credential = Get-Credential -Message 'Using Windows authentication. Please enter your Windows credentials for the host computer.'
$auth = 'UserPassword'
$artifactUrl = Get-BcArtifactUrl -type 'OnPrem' -country 'nl' -select 'Latest'
$licenseFile = 'M:\Developer\FLFs\tegos_nfr (DE BC 2504).bclicense'
New-BcContainer `
    -accept_eula `
    -containerName $containerName `
    -credential $credential `
    -auth $auth `
    -artifactUrl $artifactUrl `
    -includeTestToolkit `
    -includePerformanceToolkit `
    -licenseFile $licenseFile `
    -dns 'hostDNS' `
    -isolation 'hyperv' `
    -memoryLimit 8G `
    -updateHosts