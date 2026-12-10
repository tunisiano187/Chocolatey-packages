Import-Module chocolatey-AU

$zipUrl = 'https://www.crucial.com/content/dam/crucial/support/storage-executive-win-64.zip'

function global:au_GetLatest {
    . ..\..\scripts\Get-FileVersion.ps1

    # Read current checksum and version from committed install script
    $install   = Get-Content "$PSScriptRoot\tools\chocolateyinstall.ps1" -Raw
    $storedChk = [regex]::Match($install, "(?m)^\`$checksum64\s*=\s*'([^']+)'").Groups[1].Value
    $storedVer = [regex]::Match($install, "(?m)^\`$version\s*=\s*'([^']+)'").Groups[1].Value

    if (-not $storedChk -or -not $storedVer) {
        throw "Could not parse current checksum or version from chocolateyinstall.ps1"
    }

    # Compute checksum of the latest ZIP (static URL always points to current release)
    $FileVersion = Get-FileVersion $zipUrl

    # If checksum unchanged, there is no update
    if ($FileVersion.Checksum -ieq $storedChk) {
        return @{ URL64 = $zipUrl; Version = $storedVer }
    }

    # Checksum changed -- extract the EXE to determine the new version number
    $tmpDir = Join-Path ([System.IO.Path]::GetTempPath()) "crucial-se-$(Get-Random)"
    New-Item -ItemType Directory -Path $tmpDir -Force | Out-Null
    try {
        $zipPath = Join-Path $tmpDir 'se.zip'
        Invoke-WebRequest -Uri $zipUrl -OutFile $zipPath -UseBasicParsing
        Expand-Archive -Path $zipPath -DestinationPath $tmpDir -Force
        $exeFile = Get-ChildItem -Path $tmpDir -Filter '*.exe' -Recurse | Select-Object -First 1
        if (-not $exeFile) { throw "No EXE found in crucial storage-executive ZIP" }
        $version = $exeFile.VersionInfo.FileVersion
        if (-not $version) {
            $version = [regex]::Match($exeFile.Name, 'storage-executive-([\d.]+)').Groups[1].Value
        }
        if (-not $version) { throw "Could not determine version from ZIP contents" }
    } finally {
        Remove-Item $tmpDir -Recurse -Force -ErrorAction SilentlyContinue
    }

    return @{
        URL64          = $zipUrl
        Version        = $version
        Checksum64     = $FileVersion.Checksum
        ChecksumType64 = $FileVersion.ChecksumType
    }
}

function global:au_AfterUpdate($Package) {
    Import-Module ..\..\scripts\au_extensions.psm1
    Invoke-VirusTotalScan $Package
}

function global:au_SearchReplace {
    @{
        'tools\chocolateyinstall.ps1' = @{
            "(^[$]url64\s*=\s*)('.*')"          = "`$1'$($Latest.URL64)'"
            "(^[$]version\s*=\s*)('.*')"        = "`$1'$($Latest.Version)'"
            "(^[$]checksum64\s*=\s*)('.*')"     = "`$1'$($Latest.Checksum64)'"
            "(^[$]checksumType64\s*=\s*)('.*')" = "`$1'$($Latest.ChecksumType64)'"
        }
    }
}

Update-Package -ChecksumFor none
