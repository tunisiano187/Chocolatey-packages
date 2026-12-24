$ErrorActionPreference = 'Stop'
import-module chocolatey-AU

$feed = 'https://api.voicemod.net/v1/nextgen/update/win'
# Voicemod's own web installer: a 6 MB bootstrapper that downloads the current app. The full installers lag the app and hit its forced-reinstall gate
$bootstrapperUrl = 'https://flagship-versions.voicemod.net/1.6.24/VoicemodInstaller_1.6.24.exe'

function global:au_SearchReplace {
  @{
    'tools/chocolateyinstall.ps1' = @{
      '(?i)(^\s*\$url64\s*=\s*)(''.*'')'          = "`$1'$($Latest.Url64)'"
      '(?i)(^\s*\$checksum64\s*=\s*)(''.*'')'     = "`$1'$($Latest.Checksum64)'"
      '(?i)(^\s*\$checksumType64\s*=\s*)(''.*'')' = "`$1'$($Latest.ChecksumType64)'"
    }
  }
}

function global:au_BeforeUpdate {
  $Latest.ChecksumType64 = 'sha256'
  $Latest.Checksum64 = Get-RemoteChecksum $Latest.Url64 -Algorithm $Latest.ChecksumType64
}

function global:au_GetLatest {
  # the package version follows the app version in the update feed; the installer URL stays on the bootstrapper
  @{
    Version = (Invoke-RestMethod -Uri $feed -UseBasicParsing).appVersion
    Url64   = $bootstrapperUrl
  }
}

update -ChecksumFor none -NoReadme
