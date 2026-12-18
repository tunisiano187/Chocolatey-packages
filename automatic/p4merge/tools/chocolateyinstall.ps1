$ErrorActionPreference = 'Stop';

$packageName      = $env:ChocolateyPackageName
$url64            = 'https://cdist2.perforce.com/perforce/r26.4/bin.ntx64/p4vinst64.exe'
$checksum         = '70A06C55487F6158BFE04AB78AB31BEC7F6BE05D8C3EB2345F90F3A732F8165C'
$checksumType     = 'sha256'

$packageArgs = @{
  packageName     = $packageName
  fileType        = 'EXE'
  url64bit        = $url64
  checksum64      = $checksum
  checksumType64  = $checksumType

  softwareName    = 'Helix Core*'

  validExitCodes  = @(0, 3010, 1641)
  silentArgs      = '/s REMOVEAPPS=P4V,P4ADMIN,P4'
}

Install-ChocolateyPackage @packageArgs
