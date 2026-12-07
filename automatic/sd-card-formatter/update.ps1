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

	. ..\..\scripts\Get-FileVersion.ps1
	$FileVersion = Get-FileVersion $url32
	$installContent = Get-Content "$PSScriptRoot\tools\chocolateyinstall.ps1" -Raw
	$current_checksum = [regex]::Match($installContent, "\`$Checksum\s*=\s*'([a-fA-F0-9]+)'").Groups[1].Value
	if ($current_checksum -and $current_checksum -ne $FileVersion.Checksum) {
		try {
			$lastModified = (Invoke-WebRequest -Uri $url32 -Method Head -UseBasicParsing).Headers['Last-Modified']
			$dateStamp = ([datetime]::Parse($lastModified)).ToString('yyyyMMdd')
		} catch {
			$dateStamp = Get-Date -Format 'yyyyMMdd'
		}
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
