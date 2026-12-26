$ErrorActionPreference = 'Stop'
$packageName    = $env:ChocolateyPackageName
$toolsDir       = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url            = 'https://github.com/duplicati/duplicati/releases/download/v2.4.2.102_canary_2026-12-26/duplicati-2.4.2.102_canary_2026-12-26-win-x64-gui.zip'
$checksum       = '40ba88c6d13f5e62857529273c1bdd604ba193e75ce4ae6a55f627c3988af2d8'
$checksumType   = 'sha256'


$packageArgs = @{
  packageName   = $packageName
  unzipLocation = $toolsDir
  fileType      = 'ZIP'
  url           = $url
  checksum      = $checksum
  checksumType  = $checksumType
}

Install-ChocolateyZipPackage @packageArgs
