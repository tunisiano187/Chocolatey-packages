$ErrorActionPreference = 'Stop'
$toolsPath = Split-Path $MyInvocation.MyCommand.Definition

$packageArgs = @{
    packageName    = $env:ChocolateyPackageName
    fileType       = 'exe'
    silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
    file           = (Get-Item "$toolsPath\*.exe").FullName
    validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
