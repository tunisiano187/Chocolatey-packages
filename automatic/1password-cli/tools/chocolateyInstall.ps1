$ErrorActionPreference = 'Stop';

$packageName      = '1password-cli'
$toolsDir         = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url              = 'https://cache.agilebits.com/dist/1P/op2/pkg/v2.43.0/op_windows_386_v2.43.0.zip'
$checksum         = 'E72AAAB16266772454669DC8762E9D17841AA30D10470803BCBB95631C0156B2'
$checksumType     = 'sha256'
$url64            = 'https://cache.agilebits.com/dist/1P/op2/pkg/v2.43.0/op_windows_amd64_v2.43.0.zip'
$checksum64       = 'F78E23D281B818F10420CC8380A0E8991F51E746F8E06E1F992EF9B296ABC12B'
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
