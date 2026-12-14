$ErrorActionPreference = 'Stop';

$packageName = $env:ChocolateyPackageName
$url32='https://cdn.confiared.com/ultracopier.herman-brule.com/files/3.1.0.8/ultracopier-windows-x86-3.1.0.8-setup.exe'
$url64='https://cdn.confiared.com/ultracopier.herman-brule.com/files/3.1.0.8/ultracopier-windows-x86_64-3.1.0.8-setup.exe'
$checksum32='3cad33b756fc134a5b41057e0221fc5c05dffef42846e112ec6f60d4c5deac0f'
$checksum64='b54349cf87506cba33efd038a88bc5f947624487090a099ab8cea8253efc2e93'
$checksumType='sha256'

$packageArgs = @{
  packageName   = $packageName
  fileType      = 'EXE'
  url           = $url32
  url64			= $url64

  softwareName  = 'ultracopier*'

  checksum      = $checksum32
  checksumType  = $checksumType
  checksum64      = $checksum64
  checksumType64  = $checksumType


  silentArgs    = "/S"
  validExitCodes= @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs

