Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$gameVersion = '1.20.1'
$loader = 'fabric'
$fabricLoaderVersion = '0.18.5'

$packName = 'Create Steam Skies Curated'
$packVersionId = '2026.04.03-fabric-1.20.1'
$packSummary = 'Curated Create + Steam ''n'' Rails + Valkyrien Skies pack for Minecraft 1.20.1 Fabric, tuned for compatibility and macOS Ventura-friendly performance.'

$rootMods = @(
    @{ slug = 'create-fabric'; version = '6.0.8.1+build.1744-mc1.20.1'; side = 'both' }
    @{ slug = 'fabric-api'; version = '0.92.7+1.20.1'; side = 'both' }
    @{ slug = 'create-steam-n-rails'; version = '1.7.1+fabric-mc1.20.1'; side = 'both' }
    @{ slug = 'valkyrien-skies'; version = '1.20.1-fabric-2.4.9'; side = 'both' }
    @{ slug = 'eureka'; version = '1.20.1-fabric-1.5.4-beta.3'; side = 'both' }
    @{ slug = 'create-clockwork'; version = '1.20.1-fabric-0.5.4.5'; side = 'both' }
    @{ slug = 'create-railways-navigator'; version = '1.20.1-alpha-0.9.0-C6+2'; side = 'both' }
    @{ slug = 'dragonlib'; version = '1.20.1-beta-3.0.24'; side = 'both' }
    @{ slug = 'create-trainutilities'; version = '2.3.1'; side = 'both' }
    @{ slug = 'architectury-api'; version = '9.2.14+fabric'; side = 'both' }
    @{ slug = 'copycats'; version = '2.2.2+mc.1.20.1-fabric'; side = 'both' }
    @{ slug = 'create-deco'; version = '2.1.1-1.20.1-Fabric'; side = 'both' }
    @{ slug = 'create-connected-fabric'; version = '1.1.13-mc1.20.1'; side = 'both' }
    @{ slug = 'lithium'; version = 'mc1.20.1-0.11.4-fabric'; side = 'both' }
    @{ slug = 'modernfix'; version = '5.25.2+mc1.20.1'; side = 'both' }
    @{ slug = 'ferrite-core'; version = '6.0.1'; side = 'both' }
    @{ slug = 'jade'; version = '11.13.1+fabric'; side = 'client' }
    @{ slug = 'jade-addons-fabric'; version = '5.5.1+fabric'; side = 'client' }
    @{ slug = 'journeymap'; version = '1.20.1-5.10.1-fabric'; side = 'client' }
    @{ slug = 'resourcify'; version = '1.7.0'; side = 'client' }
    @{ slug = 'fabric-language-kotlin'; version = '1.13.4+kotlin.2.2.0'; side = 'client' }
    @{ slug = 'modmenu'; version = '7.2.2'; side = 'client' }
    @{ slug = 'sodium'; version = 'mc1.20.1-0.5.13-fabric'; side = 'client' }
    @{ slug = 'indium'; version = '1.0.36+mc1.20.1'; side = 'client' }
    @{ slug = 'entityculling'; version = '1.9.2'; side = 'client' }
    @{ slug = 'dynamic-fps'; version = '3.9.5'; side = 'client' }
    @{ slug = 'macos-input-fixes'; version = '1.12'; side = 'client' }
)

$apiBase = 'https://api.modrinth.com/v2'
$versionCache = @{}
$projectVersionCache = @{}
$selectedProjects = @{}
$manifestFiles = New-Object System.Collections.Generic.List[object]

function Get-EncodedArray([string[]] $values) {
    return [Uri]::EscapeDataString(($values | ConvertTo-Json -Compress))
}

function Invoke-ModrinthGet([string] $uri) {
    return Invoke-RestMethod -Uri $uri -Headers @{ 'User-Agent' = 'CodexCreatePackBuilder/1.0' }
}

function Get-VersionById([string] $versionId) {
    if (-not $versionCache.ContainsKey($versionId)) {
        $versionCache[$versionId] = Invoke-ModrinthGet "$apiBase/version/$versionId"
    }
    return $versionCache[$versionId]
}

function Select-BestVersion($versions, [string] $requestedVersion) {
    if ($requestedVersion) {
        $exact = @($versions | Where-Object { $_.version_number -eq $requestedVersion })
        if ($exact.Count -gt 0) {
            return $exact[0]
        }

        $loose = @(
            $versions | Where-Object {
                $_.name -like "*$requestedVersion*" -or
                $_.version_number -like "$requestedVersion*" -or
                @(($_.files | Where-Object { $_.primary } | Select-Object -First 1).filename) -like "*$requestedVersion*"
            }
        )

        if ($loose.Count -gt 0) {
            return $loose[0]
        }

        throw "No Modrinth version matched '$requestedVersion'."
    }

    $rank = @{
        release = 3
        beta = 2
        alpha = 1
    }

    return $versions |
        Sort-Object -Property @{ Expression = { $rank[$_.version_type] } ; Descending = $true }, @{ Expression = { [DateTime]$_.date_published } ; Descending = $true } |
        Select-Object -First 1
}

function Get-ProjectVersion([string] $projectRef, [string] $requestedVersion) {
    $cacheKey = "$projectRef|$requestedVersion"
    if ($projectVersionCache.ContainsKey($cacheKey)) {
        return $projectVersionCache[$cacheKey]
    }

    $loaderQuery = Get-EncodedArray @($loader)
    $gameVersionQuery = Get-EncodedArray @($gameVersion)
    $uri = "$apiBase/project/$projectRef/version?loaders=$loaderQuery&game_versions=$gameVersionQuery"
    $versions = @(Invoke-ModrinthGet $uri)

    if ($versions.Count -eq 0) {
        throw "No versions found for project '$projectRef' on $gameVersion / $loader."
    }

    $selected = Select-BestVersion -versions $versions -requestedVersion $requestedVersion
    $projectVersionCache[$cacheKey] = $selected
    return $selected
}

function Get-EnvObject([string] $side) {
    switch ($side) {
        'client' {
            return [ordered]@{
                client = 'required'
                server = 'unsupported'
            }
        }
        'server' {
            return [ordered]@{
                client = 'unsupported'
                server = 'required'
            }
        }
        default {
            return $null
        }
    }
}

function Merge-Side([string] $existingSide, [string] $newSide) {
    $rank = @{
        server = 1
        client = 2
        both = 3
    }

    if ($rank[$newSide] -gt $rank[$existingSide]) {
        return $newSide
    }

    return $existingSide
}

function Add-VersionToManifest($version, [string] $side) {
    $projectId = $version.project_id
    $primaryFile = $version.files | Where-Object { $_.primary } | Select-Object -First 1
    if (-not $primaryFile) {
        $primaryFile = $version.files | Select-Object -First 1
    }
    if (-not $primaryFile) {
        throw "Version '$($version.id)' has no downloadable files."
    }

    if ($selectedProjects.ContainsKey($projectId)) {
        $selectedProjects[$projectId].side = Merge-Side -existingSide $selectedProjects[$projectId].side -newSide $side
        return
    }

    $fileEntry = [ordered]@{
        path = "mods/$($primaryFile.filename)"
        hashes = [ordered]@{
            sha1 = $primaryFile.hashes.sha1
            sha512 = $primaryFile.hashes.sha512
        }
        downloads = @($primaryFile.url)
        fileSize = [int64]$primaryFile.size
    }

    $envObject = Get-EnvObject -side $side
    if ($envObject) {
        $fileEntry.env = $envObject
    }

    $selectedProjects[$projectId] = [ordered]@{
        version = $version
        side = $side
        fileEntry = $fileEntry
    }

    $manifestFiles.Add($fileEntry) | Out-Null
}

function Resolve-Dependencies($version, [string] $side) {
    foreach ($dependency in @($version.dependencies)) {
        if ($dependency.dependency_type -ne 'required') {
            continue
        }

        if ($dependency.project_id) {
            if ($selectedProjects.ContainsKey($dependency.project_id)) {
                $selectedProjects[$dependency.project_id].side = Merge-Side -existingSide $selectedProjects[$dependency.project_id].side -newSide $side
                continue
            }

            $dependencyVersion = if ($dependency.version_id) {
                Get-VersionById -versionId $dependency.version_id
            } else {
                Get-ProjectVersion -projectRef $dependency.project_id -requestedVersion $null
            }

            Add-VersionToManifest -version $dependencyVersion -side $side
            Resolve-Dependencies -version $dependencyVersion -side $side
            continue
        }

        if ($dependency.version_id) {
            $dependencyVersion = Get-VersionById -versionId $dependency.version_id
            Add-VersionToManifest -version $dependencyVersion -side $side
            Resolve-Dependencies -version $dependencyVersion -side $side
        }
    }
}

foreach ($rootMod in $rootMods) {
    $version = Get-ProjectVersion -projectRef $rootMod.slug -requestedVersion $rootMod.version
    Add-VersionToManifest -version $version -side $rootMod.side
}

foreach ($selected in @($selectedProjects.Values)) {
    Resolve-Dependencies -version $selected.version -side $selected.side
}

$sortedFiles = $manifestFiles | Sort-Object -Property path

$manifest = [ordered]@{
    formatVersion = 1
    game = 'minecraft'
    versionId = $packVersionId
    name = $packName
    summary = $packSummary
    files = $sortedFiles
    dependencies = [ordered]@{
        minecraft = $gameVersion
        'fabric-loader' = $fabricLoaderVersion
    }
}

$buildRoot = Join-Path $PSScriptRoot 'mrpack-build'
$distRoot = Join-Path $PSScriptRoot 'dist'
$manifestPath = Join-Path $buildRoot 'modrinth.index.json'
$mrpackPath = Join-Path $distRoot 'create-steam-skies-curated-1.20.1-fabric.mrpack'

if (Test-Path -LiteralPath $buildRoot) {
    Remove-Item -LiteralPath $buildRoot -Recurse -Force
}
if (-not (Test-Path -LiteralPath $distRoot)) {
    New-Item -ItemType Directory -Path $distRoot | Out-Null
}
New-Item -ItemType Directory -Path $buildRoot | Out-Null

$manifest | ConvertTo-Json -Depth 20 | Set-Content -LiteralPath $manifestPath -Encoding UTF8

if (Test-Path -LiteralPath $mrpackPath) {
    Remove-Item -LiteralPath $mrpackPath -Force
}

Add-Type -AssemblyName System.IO.Compression.FileSystem
[System.IO.Compression.ZipFile]::CreateFromDirectory($buildRoot, $mrpackPath)

Write-Output "Built: $mrpackPath"
Write-Output "Mods in pack: $($sortedFiles.Count)"
