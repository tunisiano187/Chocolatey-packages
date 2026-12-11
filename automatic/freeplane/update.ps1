$ErrorActionPreference = 'Stop'
import-module chocolatey-AU
Import-Module ..\..\scripts\au_extensions.psm1

function global:au_SearchReplace {
	@{
		'.\legal\VERIFICATION.txt' = @{
			"(?i)(\s+x32:).*"            = "`${1} $($Latest.URL32)"
			"(?i)(Get-RemoteChecksum).*" = "`${1} $($Latest.URL32)"
			"(?i)(\s+checksum32:).*"     = "`${1} $($Latest.Checksum32)"
		}
	}
}

function global:au_BeforeUpdate {
	$version = $Latest.Version
	$majorMinor = ($version -split '\.')[0..1] -join '.'
	$licenseBranch = "$majorMinor.x"
	try {
		Invoke-WebRequest -Uri "https://raw.githubusercontent.com/freeplane/freeplane/$licenseBranch/license.txt" -OutFile "legal\LICENSE.txt" -UseBasicParsing -ErrorAction Stop
	} catch {
		Invoke-WebRequest -Uri "https://raw.githubusercontent.com/freeplane/freeplane/1.12.x/license.txt" -OutFile "legal\LICENSE.txt" -UseBasicParsing
	}
	Get-ChildItem "tools\*.exe" -ErrorAction SilentlyContinue | Remove-Item -Force

	$fileName = "Freeplane-Setup-$version.exe"
	# Use an absolute path: [System.IO.File]::OpenRead() resolves relative paths against .NET's
	# process working directory, which can differ from PowerShell's $PWD during an AU run.
	$destPath = Join-Path $PSScriptRoot "tools\$fileName"

	Invoke-WebRequest -Uri $Latest.URL32 -OutFile $destPath -UseBasicParsing -ErrorAction Stop

	if (-not (Test-Path $destPath) -or (Get-Item $destPath).Length -eq 0) {
		throw "Downloaded file is empty or missing: $destPath"
	}

	# Confirm the downloaded file is a Windows PE executable (not an error HTML page).
	$header = [byte[]]::new(2)
	$stream = [System.IO.File]::OpenRead($destPath)
	try { $stream.Read($header, 0, 2) | Out-Null } finally { $stream.Close() }
	if ($header[0] -ne 0x4D -or $header[1] -ne 0x5A) {
		throw "Downloaded file is not a valid Windows executable: $destPath"
	}

	$Latest.Checksum32 = (Get-FileHash -Path $destPath -Algorithm SHA512).Hash
	$Latest.ChecksumType32 = 'sha512'
	# Setting FileName32 prevents Invoke-VirusTotalScan from treating the embedded exe as
	# disposable scratch data and deleting it after the scan (see au_AfterUpdate).
	$Latest.FileName32 = $fileName
}

function global:au_AfterUpdate($Package) {
	Invoke-VirusTotalScan $Package
}

function global:au_GetLatest {
	$release = Invoke-RestMethod -Uri 'https://api.github.com/repos/freeplane/freeplane/releases/latest' -UseBasicParsing

	$version = $release.tag_name -replace '^release-', ''

	$exe = $release.assets | Where-Object { $_.name -eq "Freeplane-Setup-$version.exe" } | Select-Object -First 1

	if (-not $exe) {
		throw "No matching Freeplane-Setup-$version.exe asset found in GitHub release $($release.tag_name)"
	}

	return @{ URL32 = $exe.browser_download_url; Version = $version }
}

update -ChecksumFor none
