# *******************************************************************
# FreeSpeech - P2P Encrypted Messaging
# -----------------------------------------------------------------------
# Copyright (c) 2024-2026 Thomas Gourgnier
# Licensed under the GNU Affero General Public License v3.0 or later.
# SPDX-License-Identifier: AGPL-3.0-or-later
# *******************************************************************
#
# Builds the archive of a server to download and install: freespeech-<program>-<version>.tar.gz, plus SHA256SUMS.
# Each archive holds publish/ (the program, as `dotnet publish -c Release`), deploy/ (service, nginx example, configuration model, update script)
# and install.sh (scripts\... deploy\install-server.sh). The version is the one of version.props.
# Each archive goes to out\<program>\release with its SHA256SUMS, never to out\<program>\publish (the folder of the deployment to the VM).
#   scripts\package-server.ps1                      all three servers
#   scripts\package-server.ps1 -Component relay     one server (relay | push | directory)
param([ValidateSet('all', 'relay', 'push', 'directory')][string]$Component = 'all')
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
Set-Location $root

# Per server: the project, the key of its version in version.props, the archive name.
$servers = [ordered]@{
    relay     = @{ Project = 'freespeech.relay\FreeSpeech.Relay.csproj';         Key = 'FsRelayVersion';     Dll = 'FreeSpeech.Relay.dll' }
    push      = @{ Project = 'freespeech.push\FreeSpeech.Push.csproj';           Key = 'FsPushVersion';      Dll = 'FreeSpeech.Push.dll' }
    directory = @{ Project = 'freespeech.directory\FreeSpeech.Directory.csproj'; Key = 'FsDirectoryVersion'; Dll = 'FreeSpeech.Directory.dll' }
}
$props = [xml](Get-Content (Join-Path $root 'version.props'))
$installer = Join-Path $root 'deploy\install-server.sh'
$shortcuts = Join-Path $root 'deploy\install-shortcuts.sh'
if (-not (Test-Path $installer)) { throw "$installer not found" }

$names = if ($Component -eq 'all') { $servers.Keys } else { @($Component) }
foreach ($name in $names) {
    $s = $servers[$name]
    $version = $props.Project.PropertyGroup.($s.Key) | Where-Object { $_ } | Select-Object -First 1
    if (-not $version) { throw "$($s.Key) not found in version.props" }
    $folder = "freespeech-$name-$version"
    $releaseDir = Join-Path $root "out\$name\release"
    $work = Join-Path $releaseDir 'work'
    New-Item -ItemType Directory -Force -Path $releaseDir | Out-Null
    $stage = Join-Path $work $folder
    if (Test-Path $stage) { Remove-Item $stage -Recurse -Force }
    New-Item -ItemType Directory -Force -Path $stage | Out-Null

    Write-Host "== $name $version"
    dotnet publish $s.Project -c Release -o (Join-Path $stage 'publish')
    if ($LASTEXITCODE -ne 0) { throw "publish of $name failed" }
    Copy-Item (Join-Path $root "deploy\$name") (Join-Path $stage 'deploy') -Recurse
    Copy-Item $installer (Join-Path $stage 'install.sh')
    Copy-Item $shortcuts (Join-Path $stage 'deploy\install-shortcuts.sh')
    [IO.File]::WriteAllText((Join-Path $stage 'VERSION'), "$name $version`n", (New-Object System.Text.UTF8Encoding($false)))

    # Nothing secret or local may travel in an archive.
    $forbidden = Get-ChildItem $stage -Recurse -Force -File | Where-Object { $_.Name -in 'appsettings.Local.json', 'phrases.txt' -or $_.Name -match '\.(keystore|jks|pfx|p12|pem)$' -or $_.FullName -match '\\secrets\\' }
    if ($forbidden) { throw "forbidden file in the $name archive: $($forbidden[0].FullName)" }
    if (-not (Test-Path (Join-Path $stage "publish\$($s.Dll)"))) { throw "$($s.Dll) missing from the $name publication" }

    $archive = Join-Path $releaseDir "$folder.tar.gz"
    if (Test-Path $archive) { Remove-Item $archive -Force }
    # Relative paths: the tar of Git for Windows takes "C:" for a remote host.
    Push-Location $releaseDir
    try { & tar -C work -czf "$folder.tar.gz" $folder } finally { Pop-Location }
    if ($LASTEXITCODE -ne 0) { throw "tar of $name failed" }
    $hash = (Get-FileHash $archive -Algorithm SHA256).Hash.ToLower()
    Remove-Item $work -Recurse -Force
    [IO.File]::WriteAllText((Join-Path $releaseDir 'SHA256SUMS'), "$hash  $folder.tar.gz`n", (New-Object System.Text.UTF8Encoding($false)))
    "{0} ({1:N1} MB)" -f $archive, ((Get-Item $archive).Length / 1MB)
}
