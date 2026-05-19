$containerName = "pak"
$publishedApps = Get-BcContainerAppInfo -sort DependenciesFirst -containerName $containerName -tenantSpecificProperties

foreach ($publishedApp in $publishedApps) {
    if ($publishedApp.IsInstalled -ne "false" ) {

        Write-Host $publishedApp.Name $publishedApp.Version $publishedApp.AppId

        #do i have any duplicate of this apps

        foreach ($app in $publishedApps) {
            if ($app.AppId -eq "7f8c6a2c-adac-49de-9e2c-984ff661536e" ) {
                Write-Host $publishedApp.Name $publishedApp.Version
            }
        }
    }

}










#foreach ($apps in $publishedApps)
#{
#if ($apps.Publisher -ne "Microsoft" -and $apps.IsInstalled -ne "false" ) {

#Write-Host $apps.Name 
#Write-Host $apps.Version
#Install-BcContainerApp -containerName $containerName -appName $apps.Name -appVersion $apps.Version -tenant default
# } 

#}
