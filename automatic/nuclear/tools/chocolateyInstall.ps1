$ErrorActionPreference = 'Stop'
$packageName = 'nuclear'
$packageArgs = @{
  packageName    = $packageName
  fileType       = 'exe'
  url64bit       = 'https://github.com/nukeop/nuclear/releases/download/player%401.59.1/Nuclear_1.59.1_x64-setup.exe'
  checksum64     = '393B158E59414C5FE59B74A7E5638EB1CB8FF8529B527FB365FB36F4F820A87D'
  checksumType64 = 'sha256'
  silentArgs     = '/S'
  validExitCodes = @(0)
}
Install-ChocolateyPackage @packageArgs
