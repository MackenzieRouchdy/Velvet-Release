# Installs the newest Velvet release on Windows.
#
#   irm https://raw.githubusercontent.com/MackenzieRouchdy/Velvet-Release/main/install.ps1 | iex
#
# It finds the newest release on this repository, pre-releases included,
# picks the installer for this PC (x64 or ARM64), downloads it to the
# Downloads folder, installs Velvet for the current user without asking
# questions, and starts it. It needs no administrator rights.

$ErrorActionPreference = 'Stop'
# Windows PowerShell draws a progress bar so slowly that it makes large
# downloads many times slower.
$ProgressPreference = 'SilentlyContinue'
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

$repo = 'MackenzieRouchdy/Velvet-Release'

# The architecture of Windows itself, also when PowerShell runs emulated.
$arch = $null
try {
    $arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
} catch {}
if (-not $arch) {
    $arch = if ($env:PROCESSOR_ARCHITEW6432) { $env:PROCESSOR_ARCHITEW6432 } else { $env:PROCESSOR_ARCHITECTURE }
}
switch -Regex ($arch) {
    '^(Arm64|ARM64)$' { $suffix = 'windows-arm64-setup.exe' }
    '^(X64|AMD64)$'   { $suffix = 'windows-x64-setup.exe' }
    default { throw "Velvet runs on 64-bit Windows (x64 or ARM64). This PC reports '$arch'." }
}

Write-Host "Looking for the newest Velvet release..."
$releases = Invoke-RestMethod -Uri "https://api.github.com/repos/$repo/releases?per_page=10" -Headers @{ 'User-Agent' = 'velvet-install' }
$release = $releases | Where-Object { -not $_.draft } | Select-Object -First 1
if (-not $release) { throw "No Velvet release was found on https://github.com/$repo/releases." }
$asset = $release.assets | Where-Object { $_.name -like "*-$suffix" } | Select-Object -First 1
if (-not $asset) { throw "Release $($release.tag_name) has no installer for this PC ($suffix)." }

$downloads = Join-Path $env:USERPROFILE 'Downloads'
New-Item -ItemType Directory -Force -Path $downloads | Out-Null
$installer = Join-Path $downloads $asset.name

Write-Host "Downloading $($asset.name)..."
Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $installer -UseBasicParsing
if ((Get-Item $installer).Length -ne $asset.size) {
    throw "The download of $($asset.name) is incomplete. Run the command again."
}

Write-Host "Installing Velvet $($release.tag_name)..."
$process = Start-Process -FilePath $installer -ArgumentList '/S' -Wait -PassThru
if ($process.ExitCode -ne 0) {
    throw "The installer stopped with exit code $($process.ExitCode). Run $installer by hand to see why."
}

$app = Join-Path $env:LOCALAPPDATA 'Velvet\Velvet.exe'
if (Test-Path $app) {
    Write-Host "Velvet is installed. Starting it..."
    Start-Process -FilePath $app
} else {
    Write-Host "Velvet is installed. Start it from the Start menu."
}
