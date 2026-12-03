$ErrorActionPreference = 'Stop';
$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url64      = 'https://github.com/QIDITECH/QIDISlicer/releases/download/V1.2.5/QIDISlicer_Setup_1.2.5_Win64.exe'
$checksum64 = 'a9b8b82b328aa0476b100775f228896aef910a91a2be1e4377a623fd81c6ff85'

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  fileType       = 'EXE'
  url64bit       = $url64
  softwareName   = 'QIDISlicer*'
  checksum64     = $checksum64
  checksumType64 = 'sha256'
  silentArgs     = '/S'
  validExitCodes = @(0)
}

Install-ChocolateyPackage @packageArgs
