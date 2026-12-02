$ErrorActionPreference = 'Stop'
$packageName = 'nuclear'
$packageArgs = @{
  packageName    = $packageName
  fileType       = 'exe'
  url64bit       = 'https://github.com/nukeop/nuclear/releases/download/player%401.57.0/Nuclear_1.57.0_x64-setup.exe'
  checksum64     = 'E212862F8EB8D1EDE2D8242D6AAF6E3A1CF29FF65278650B2892E7F27C67E6F4'
  checksumType64 = 'sha256'
  silentArgs     = '/S'
  validExitCodes = @(0)
}
Install-ChocolateyPackage @packageArgs
