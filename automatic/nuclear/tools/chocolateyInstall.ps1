$ErrorActionPreference = 'Stop'
$packageName = 'nuclear'
$packageArgs = @{
  packageName    = $packageName
  fileType       = 'exe'
  url64bit       = 'https://github.com/nukeop/nuclear/releases/download/player%401.59.0/Nuclear_1.59.0_x64-setup.exe'
  checksum64     = 'C08190B9B8D80DC0FE1AD93B8A9251D99B4D033CD52DCD3B6300E26201C75F39'
  checksumType64 = 'sha256'
  silentArgs     = '/S'
  validExitCodes = @(0)
}
Install-ChocolateyPackage @packageArgs
