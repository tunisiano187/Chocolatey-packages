$ErrorActionPreference = 'Stop'
Import-Module chocolatey-AU

$releases = "https://www.zimbra.com/zimbra-desktop-download/"

function global:au_SearchReplace {
    @{
        'tools\chocolateyInstall.ps1' = @{
            "(^[$]url\s*=\s*)('.*')"          = "`$1'$($Latest.URL32)'"
            "(^[$]checksum\s*=\s*)('.*')"     = "`$1'$($Latest.Checksum32)'"
            "(^[$]checksumType\s*=\s*)('.*')" = "`$1'$($Latest.ChecksumType32)'"
        }
    }
}

function global:au_BeforeUpdate {
    . ..\..\scripts\Get-FileVersion.ps1
    $FileVersion = Get-FileVersion $Latest.URL32
    $Latest.Checksum32     = $FileVersion.Checksum
    $Latest.ChecksumType32 = $FileVersion.ChecksumType
}

function global:au_AfterUpdate($Package) {
    Import-Module ..\..\scripts\au_extensions.psm1
    Invoke-VirusTotalScan $Package
}

function global:au_GetLatest {
    # zimbra.com/zimbra-desktop-download serves a WordPress page whose download links
    # are injected by a HubSpot lead-capture form (with reCAPTCHA Enterprise). The .exe
    # and .sha* links are never present in the raw HTML returned by Invoke-WebRequest, so
    # the previous approach of filtering .Links for .exe always produced $null and then
    # threw "You cannot call a method on a null-valued expression" on the .split() call.
    #
    # The download URL also embeds an opaque build hash and timestamp that differ per
    # release and cannot be predicted from the version number alone:
    #   files.zimbra.com/downloads/zxui/<ver>/Zimbra_Desktop_<ver>_<hash>_<ts>.exe
    # Automatic URL discovery therefore requires a full browser (to submit the form) which
    # is not available in CI. This package needs manual maintenance when a new version
    # ships: update chocolateyInstall.ps1 with the new URL+checksum, bump the nuspec, and
    # push. The AU updater here just confirms the current download URL is still alive so
    # the daily run stays green and reports "no updates" rather than an error.
    $install  = Get-Content "$PSScriptRoot\tools\chocolateyInstall.ps1" -Raw
    $url32    = [regex]::Match($install, "(?m)^\`$url\s*=\s*'([^']+)'").Groups[1].Value
    $version  = [regex]::Match($url32,  'zxui/([\d.]+)/').Groups[1].Value

    if (-not $url32 -or -not $version) {
        throw "Could not parse current URL or version from chocolateyInstall.ps1"
    }

    $resp = Invoke-WebRequest -Uri $url32 -Method Head -UseBasicParsing -ErrorAction Stop
    if ($resp.StatusCode -ne 200) {
        throw "Current Zimbra Desktop URL returned HTTP $($resp.StatusCode) -- manual update may be needed: $url32"
    }

    return @{ URL32 = $url32; Version = $version }
}

update -ChecksumFor none
