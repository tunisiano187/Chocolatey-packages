$ErrorActionPreference = 'Stop'

$url64          = 'https://flagship-versions.voicemod.net/1.6.24/VoicemodInstaller_1.6.24.exe'
$checksum64     = 'c35cfd1cf0c455fc973f447cd3aad4a08e957bd7a38421a3a2b039acb0fd6232'
$checksumType64 = 'sha256'

# The installer asks to close a running Voicemod, so stop it first
Get-Process -Name 'Voicemod', 'QtWebEngineProcess', 'crashpad_handler' -ErrorAction SilentlyContinue | Stop-Process -Force

# Same installer version already registered: Setup shows a Yes/No prompt that /SUPPRESSMSGBOXES does not answer, so remove it first
$installerVersion = [regex]::Match($url64, '_(\d+(?:\.\d+)+)\.exe$').Groups[1].Value
[array]$existing = Get-UninstallRegistryKey -SoftwareName 'Voicemod*'
if ($existing.Count -eq 1 -and $existing[0].DisplayVersion -eq $installerVersion) {
  $uninstaller = $existing[0].UninstallString -replace '^"([^"]+)".*$', '$1'
  Start-Process -FilePath $uninstaller -ArgumentList '/VERYSILENT', '/SUPPRESSMSGBOXES', '/NORESTART' -Wait
  # the uninstaller relaunches itself from TEMP, so wait for the entry to vanish
  $deadline = (Get-Date).AddMinutes(3)
  while ((Get-UninstallRegistryKey -SoftwareName 'Voicemod*') -and (Get-Date) -lt $deadline) { Start-Sleep -Seconds 3 }
}

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  fileType       = 'exe'
  url64bit       = $url64
  checksum64     = $checksum64
  checksumType64 = $checksumType64
  softwareName   = 'Voicemod*'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART /SP-'
  validExitCodes = @(0)
}

Write-Warning 'Voicemod is freemium software; some voices and features require a paid license.'

Install-ChocolateyPackage @packageArgs
