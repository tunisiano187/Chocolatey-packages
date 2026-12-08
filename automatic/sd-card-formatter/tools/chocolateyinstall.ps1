$ErrorActionPreference     = 'Stop'
$url                       = 'https://www.sdcard.org/downloads/formatter/eula_windows/SDCardFormatterv5_WinEN_504.zip'
$Checksum                  = 'AAABF4F98077236A4EE2DD94224CF491ED23F1E059B3D506347AB3D40EB564AB'
$ChecksumType              = 'sha256'

$toolsDir   = "$(Split-Path -parent $MyInvocation.MyCommand.Definition)"

$UnzipArgs = @{
    PackageName     = $env:chocolateyPackageName
    Url             = $url
    Checksum        = $Checksum
    checksumType    = $ChecksumType
    UnzipLocation   = $toolsDir
}

Install-ChocolateyZipPackage @UnzipArgs

$fileLocation = (get-childitem -Path $toolsDir -Filter "*.exe" -Recurse).FullName

$packageArgs = @{
    packageName     = $env:chocolateyPackageName
    file            = $fileLocation
    fileType        = 'EXE'
    validExitCodes  = @(0, 3010, 1641)
    silentArgs      = '/s /v"/qn /norestart"'
}

Install-ChocolateyInstallPackage @packageArgs
