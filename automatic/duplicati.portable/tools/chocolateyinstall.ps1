$ErrorActionPreference = 'Stop'
$packageName    = $env:ChocolateyPackageName
$toolsDir       = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url            = 'https://github.com/duplicati/duplicati/releases/download/v2.4.2.0_beta_2026-12-05/duplicati-2.4.2.0_beta_2026-12-05-win-x64-gui.zip'
$checksum       = 'b0074cab7aa495950e2fcacfb22dcd1e93f52a18ccae747d6941bbc3dbbddde8'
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
