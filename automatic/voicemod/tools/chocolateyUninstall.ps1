$ErrorActionPreference = 'Stop'

# A running Voicemod makes the uninstaller show a pop-up that blocks a silent run
Get-Process -Name 'Voicemod', 'QtWebEngineProcess', 'crashpad_handler' -ErrorAction SilentlyContinue | Stop-Process -Force

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  softwareName   = 'Voicemod*'
  fileType       = 'exe'
  silentArgs     = '/VERYSILENT /SUPPRESSMSGBOXES /NORESTART'
  validExitCodes = @(0)
}

[array]$key = Get-UninstallRegistryKey -SoftwareName $packageArgs['softwareName']

if ($key.Count -eq 1) {
  $key | ForEach-Object {
    $packageArgs['file'] = ($_.UninstallString -replace '^"([^"]+)".*$', '$1')
    Uninstall-ChocolateyPackage @packageArgs
  }
} elseif ($key.Count -eq 0) {
  Write-Warning "$($packageArgs['packageName']) has already been uninstalled by other means."
} else {
  Write-Warning "$($key.Count) matches found! To prevent accidental data loss, no programs will be uninstalled."
  $key | ForEach-Object { Write-Warning "- $($_.DisplayName)" }
}

# The app can write its startup entry again while it shuts down, and the uninstaller leaves it behind
Get-Process -Name 'Voicemod', 'QtWebEngineProcess', 'crashpad_handler' -ErrorAction SilentlyContinue | Stop-Process -Force
Remove-ItemProperty -Path 'HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run' -Name 'VoicemodV3' -ErrorAction SilentlyContinue
