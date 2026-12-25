$url            = 'https://github.com/Parchive/par2cmdline/releases/download/v2.1.0/par2cmdline-2.1.0-win-x64.zip'
$checksum       = 'a0ec8a9874796b0fb5213f836261edd2a73d5e3fe2254246e8bf47612ed802df'
$checksumType   = 'sha256'
$url64          = 'https://github.com/Parchive/par2cmdline/releases/download/v2.1.0/par2cmdline-2.1.0-win-x64.zip'
$checksum64     = 'a0ec8a9874796b0fb5213f836261edd2a73d5e3fe2254246e8bf47612ed802df'
$checksumType64 = 'sha256'
$toolsDir       = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
    packageName   = $env:ChocolateyPackageName
    fileType      = 'EXE'
    Url           = $url
    Url64bit      = $url64

    UnzipLocation = $toolsDir
    checksum      = $Checksum
    checksumType  = $ChecksumType
    checksum64    = $Checksum64
    checksumType64= $ChecksumType64

}

Install-ChocolateyZipPackage @packageArgs
