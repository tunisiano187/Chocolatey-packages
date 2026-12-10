$ErrorActionPreference = 'Stop'
Import-Module chocolatey-AU

function global:au_SearchReplace {
	@{
		'tools/chocolateyInstall.ps1' = @{
			"(^[$]url\s*=\s*)('.*')"      		= "`$1'$($Latest.URL32)'"
			"(^[$]checksum\s*=\s*)('.*')" 		= "`$1'$($Latest.Checksum32)'"
			"(^[$]checksumType\s*=\s*)('.*')" 	= "`$1'$($Latest.ChecksumType32)'"
		}
	}
}

function global:au_AfterUpdate($Package) {
	. ..\..\scripts\Invoke-VirusTotalScan.ps1
	Invoke-VirusTotalScan $Package
}

function global:au_GetLatest {
	# minepi.com is behind Cloudflare and consistently blocks datacenter IPs (AppVeyor CI)
	# even with a browser User-Agent, causing a 403 and $url silently ending up empty.
	# The Windows installer has always been hosted on GitHub releases, so query the GitHub
	# releases API directly -- it is reliable from datacenter IPs and needs no authentication
	# for public repositories.
	$apiUrl  = 'https://api.github.com/repos/pi-node/pi-node/releases/latest'
	$headers = @{
		'Accept'     = 'application/vnd.github+json'
		'User-Agent' = 'chocolatey-au-updater'
	}
	$release  = Invoke-RestMethod -Uri $apiUrl -Headers $headers
	$version  = $release.tag_name
	$winAsset = $release.assets | Where-Object { $_.name -match 'Setup.*\.exe$' } | Select-Object -First 1
	if (-not $winAsset) {
		throw "No Windows installer found in pi-node release $version"
	}

	return @{ URL32 = $winAsset.browser_download_url; Version = $version }
}

update -ChecksumFor 32
