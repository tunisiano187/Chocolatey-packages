$ErrorActionPreference = 'Stop'
import-module chocolatey-AU
Import-Module ..\..\scripts\au_extensions.psm1

$releases = 'https://api.github.com/repos/QIDITECH/QIDISlicer/releases/latest'
$Owner = $releases.Split('/') | Select-Object -Last 1 -Skip 3
$repo = $releases.Split('/') | Select-Object -Last 1 -Skip 2

function global:au_SearchReplace {
	@{
		'tools/chocolateyinstall.ps1' = @{
			"(^[$]url64\s*=\s*)('.*')"      	= "`$1'$($Latest.URL64)'"
			"(^[$]checksum64\s*=\s*)('.*')" 	= "`$1'$($Latest.Checksum64)'"
		}
	}
}

function global:au_AfterUpdate($Package) {
	Invoke-VirusTotalScan $Package
}

function global:au_GetLatest {
	$tags = Get-GitHubRelease -OwnerName $Owner -RepositoryName $repo -Latest
	$urls = $tags.assets.browser_download_url | Where-Object {$_ -match "\.exe$"}
	# QIDISlicer's Windows installer asset is named "QIDISlicer_Setup_<version>_Win64.exe" -- filter
	# on "Win64" too, not just ".exe$", in case a future release ships another exe asset alongside it
	# (e.g. a separate GCodeViewer build, as PrusaSlicer-derived slicers sometimes do).
	$url64 = $urls | Where-Object {$_ -match "Win64"}
	if (-not $url64) { throw "Could not find a Win64 .exe asset in the latest release: $($tags.html_url)" }
	# Release tags are "V1.2.5" (capital V), unlike the lowercase "v" convention used elsewhere.
	$version = $tags.tag_name -replace '^[vV]', ''
	Update-Metadata -key "releaseNotes" -value $tags.html_url
	. ..\..\scripts\Get-GithubRepositoryLicense.ps1
	Update-Metadata -key "licenseUrl" -value $(Get-GithubRepositoryLicense $Owner $repo).download_url
	if($tags.prerelease -match "true") {
		$date = $tags.published_at.ToString("yyyyMMdd")
		$version = "$version-pre$($date)"
	}

	$Latest = @{ URL64 = $url64; Version = $version }
	return $Latest
}

update -ChecksumFor 64
