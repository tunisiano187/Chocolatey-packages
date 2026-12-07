$ErrorActionPreference = 'Stop'
import-module chocolatey-AU

$releases = 'https://www.sdcard.org/downloads/formatter/sd-memory-card-formatter-for-windows-download/'

function global:au_SearchReplace {
	@{
		'tools/chocolateyInstall.ps1' = @{
			"(^[$]url\s*=\s*)('.*')"      = "`$1'$($Latest.URL32)'"
			"(^[$]checksum\s*=\s*)('.*')" = "`$1'$($Latest.Checksum32)'"
			"(^[$]checksumType\s*=\s*)('.*')" = "`$1'$($Latest.ChecksumType32)'"
		}
	}
}

function global:au_AfterUpdate($Package) {
	. ..\..\scripts\Invoke-VirusTotalScan.ps1
	Invoke-VirusTotalScan $Package
}

function global:au_GetLatest {
	$url32 = "https://www.sdcard.org$(((Invoke-WebRequest -Uri $releases -UseBasicParsing).Links | Where-Object  {$_ -match 'Accept'} | Where-Object {$_.href -match '.zip'}).href.replace('./',''))"
	$url32 = [URI]::EscapeUriString($url32)
	$url = "https://www.sdcard.org/downloads/formatter/"
	$pageContent = Invoke-WebRequest -Uri $url -UseBasicParsing
	$versionPattern = 'SD Memory Card Formatter\s*(\d+\.\d+\.\d+)'
	$match = [regex]::Match($pageContent.Content, $versionPattern)
	$version = $match.Groups[1].Value
	if($version -eq '5.0.3' ) {
		$version = '5.0.3.2025011901'
	}

	$installContent = Get-Content "$PSScriptRoot\tools\chocolateyinstall.ps1" -Raw
	$current_checksum = [regex]::Match($installContent, "\`$Checksum\s*=\s*'([a-fA-F0-9]+)'").Groups[1].Value
	$current_checksumType = [regex]::Match($installContent, "\`$ChecksumType\s*=\s*'([a-zA-Z0-9]+)'").Groups[1].Value
	$nuspecContent = Get-Content "$PSScriptRoot\sd-card-formatter.nuspec" -Raw
	$committedVersion = [regex]::Match($nuspecContent, '<version>([^<]+)</version>').Groups[1].Value
	$knownDateStamp = [regex]::Match($committedVersion, '\.(\d{8})$').Groups[1].Value
	$committedBaseVersion = $committedVersion -replace '\.\d{8}$', ''

	# sdcard.org is a rolling URL: it replaces the zip's content in place without bumping the
	# version string on the page, so a plain version-string comparison misses a changed file
	# entirely (issue #4484). A full download+hash on every run would catch that, but costs a
	# ~6MB download every single day even when nothing changed upstream. Instead, check the
	# cheap Last-Modified header first (one HEAD request, no body) and only pay for the full
	# download+hash when it has actually moved past the date already baked into our own
	# committed version -- that date is ground truth for "we already verified this exact file",
	# never a substitute for hashing a file that might have changed.
	$lastModifiedDate = $null
	try {
		$lastModified = (Invoke-WebRequest -Uri $url32 -Method Head -UseBasicParsing).Headers['Last-Modified']
		$lastModifiedDate = ([datetime]::Parse($lastModified)).ToString('yyyyMMdd')
	} catch {
		$lastModifiedDate = $null
	}

	if ($lastModifiedDate -and $knownDateStamp -and $lastModifiedDate -eq $knownDateStamp -and $version -eq $committedBaseVersion) {
		return @{
			URL32          = $url32
			Version        = $committedVersion
			Checksum32     = $current_checksum
			ChecksumType32 = $current_checksumType
		}
	}

	. ..\..\scripts\Get-FileVersion.ps1
	$FileVersion = Get-FileVersion $url32
	if ($current_checksum -and $current_checksum -ne $FileVersion.Checksum) {
		$dateStamp = if ($lastModifiedDate) { $lastModifiedDate } else { Get-Date -Format 'yyyyMMdd' }
		$version = "$version.$dateStamp"
	}

	return @{
		URL32          = $url32
		Version        = $version
		Checksum32     = $FileVersion.Checksum
		ChecksumType32 = $FileVersion.ChecksumType
	}
}

update -ChecksumFor none
