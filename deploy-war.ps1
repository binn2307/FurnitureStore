$ErrorActionPreference = 'Stop'

$projectRoot = $PSScriptRoot
$tomcatHome = 'E:\tomcat\apache-tomcat-10.1.61' 
$webappsPath = Join-Path $tomcatHome 'webapps'
$jspCachePath = Join-Path $tomcatHome 'work\Catalina\localhost\FurnitureStore'
$warPath = Join-Path $projectRoot 'target\FurnitureStore.war'
$destinationPath = Join-Path $webappsPath 'FurnitureStore.war'

if (-not (Test-Path -LiteralPath $webappsPath -PathType Container)) {
    throw "Tomcat webapps folder was not found: $webappsPath"
}

Push-Location $projectRoot
try {
    & mvn clean package
    if ($LASTEXITCODE -ne 0) {
        throw "Maven build failed with exit code $LASTEXITCODE."
    }
}
finally {
    Pop-Location
}

if (-not (Test-Path -LiteralPath $warPath -PathType Leaf)) {
    throw "WAR file was not created: $warPath"
}

if (Test-Path -LiteralPath $jspCachePath) {
    Remove-Item -LiteralPath $jspCachePath -Recurse -Force
    Write-Host "Cleared Tomcat JSP cache: $jspCachePath"
}

Copy-Item -LiteralPath $warPath -Destination $destinationPath -Force
Write-Host "WAR copied to: $destinationPath"

$tomcatListener = Get-NetTCPConnection -LocalPort 9090 -State Listen -ErrorAction SilentlyContinue
if ($tomcatListener) {
    Write-Host 'Tomcat is running; waiting for its auto-deploy scan before you refresh the page.'
    Start-Sleep -Seconds 15
    Write-Host 'Deployment wait finished. Refresh the page with Ctrl+F5.'
}
else {
    Write-Host 'Tomcat is not running. Start it manually after deployment.'
}
