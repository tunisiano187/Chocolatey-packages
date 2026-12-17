$ErrorActionPreference = 'Stop';

$packageName      = '1password-cli'
$toolsDir         = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url              = 'https://cache.agilebits.com/dist/1P/op2/pkg/v2.44.0/op_windows_386_v2.44.0.zip'
$checksum         = '7842B4C03275EFECE033E8C770C883BE8A414FE8FEFBC913187E349EB04987CC'
$checksumType     = 'sha256'
$url64            = 'https://cache.agilebits.com/dist/1P/op2/pkg/v2.44.0/op_windows_amd64_v2.44.0.zip'
$checksum64       = 'CDE9DC31E5F0807B1190B852F6C3A82856D2FDBC439637440DC4883C8A598AA3'
$checksumType64   = 'sha256'

$packageArgs = @{
  packageName    = $packageName
  unzipLocation  = $toolsDir
  url            = $url
  checksum       = $checksum
  checksumType   = $checksumType
  url64          = $url64
  checksum64     = $checksum64
  checksumType64 = $checksumType64
}

Install-ChocolateyZipPackage @packageArgs
