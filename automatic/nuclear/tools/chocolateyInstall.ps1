$ErrorActionPreference = 'Stop'
$packageName = 'nuclear'
$packageArgs = @{
  packageName    = $packageName
  fileType       = 'exe'
  url64bit       = 'https://github.com/nukeop/nuclear/releases/download/player%401.58.0/Nuclear_1.58.0_x64-setup.exe'
  checksum64     = '6666369BA3F0520F8948C7E3B24F672AFE9B65BEDB19B402B64AFBE83E5F3258'
  checksumType64 = 'sha256'
  silentArgs     = '/S'
  validExitCodes = @(0)
}
Install-ChocolateyPackage @packageArgs
