$ErrorActionPreference = 'Stop'

Get-Process -Name 'Voicemod', 'QtWebEngineProcess', 'crashpad_handler' -ErrorAction SilentlyContinue | Stop-Process -Force
