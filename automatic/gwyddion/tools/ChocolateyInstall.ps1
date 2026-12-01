$ErrorActionPreference = 'Stop'
$packageName    = $env:ChocolateyPackageName
$toolsDir       = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"
$url            = 'https://sourceforge.net/projects/gwyddion/files/gwyddion/2.72/Gwyddion-2.72.win32.exe/download'
$checksum       = 'D911CE27B1785ED4D938BB1FC93D2036B959FAD63473446DFBC4E2AA9D3641CB'
$checksumType   = 'sha256'
$url64          = 'https://sourceforge.net/projects/gwyddion/files/gwyddion/2.72/Gwyddion-2.72.win64.exe/download'
$checksum64     = 'C3B4855D2AA72D3BDCF28614385134E3BCC8C7019E1DF7F1A84B736D7B7D668A'

$packageArgs = @{
  packageName    = $packageName
  fileType       = 'EXE'
  url            = $url
  checksum       = $checksum
  checksumType   = $checksumType
  url64          = $url64
  checksum64     = $checksum64
  checksumType64 = $checksumType
  validExitCodes = @(0)
  silentArgs     = '/S'
  softwareName   = 'Gwyddion'
}

Install-ChocolateyPackage @packageArgs

#Remove-Item $toolsDir\*.exe -EA SilentlyContinue | Out-Null

# UPDATE INSTRUCTIONS
# Replace EXE files
