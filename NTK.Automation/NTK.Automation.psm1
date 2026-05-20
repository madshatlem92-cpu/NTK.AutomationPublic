try {
    $moduleRoot = Split-Path -Parent $PSCommandPath
} catch {
    $moduleRoot = $null
}

if (-not $moduleRoot -or -not (Test-Path $moduleRoot)) {
    try { $moduleRoot = Split-Path -Parent $MyInvocation.MyCommand.Path } catch { }
}

if (-not $moduleRoot -or -not (Test-Path $moduleRoot)) {
    $moduleRoot = $PSScriptRoot
}

# Load Logging first (if present)
$loggingPath = Join-Path $moduleRoot 'NTK.Logging'
if (Test-Path $loggingPath) {
    Get-ChildItem -Path $loggingPath -Filter *.ps1 -Recurse | ForEach-Object { . $_.FullName }
}

# Load Users module (including Functions subfolder)
$usersPath = Join-Path $moduleRoot 'NTK.Users'
if (Test-Path $usersPath) {
    Get-ChildItem -Path $usersPath -Filter *.ps1 -Recurse | ForEach-Object { . $_.FullName }
}

# Load Groups module
$groupsPath = Join-Path $moduleRoot 'NTK.Groups'
if (Test-Path $groupsPath) {
    Get-ChildItem -Path $groupsPath -Filter *.ps1 -Recurse | ForEach-Object { . $_.FullName }
}

# Load Licensing module
$licensingPath = Join-Path $moduleRoot 'NTK.Licensing'
if (Test-Path $licensingPath) {
    Get-ChildItem -Path $licensingPath -Filter *.ps1 -Recurse | ForEach-Object { . $_.FullName }
}

# Load Reporting module
$reportingPath = Join-Path $moduleRoot 'NTK.Reporting'
if (Test-Path $reportingPath) {
    Get-ChildItem -Path $reportingPath -Filter *.ps1 -Recurse | ForEach-Object { . $_.FullName }
}

if (Get-Command -Name Write-NTKLog -ErrorAction SilentlyContinue) {
    Write-NTKLog -Message "NTK.Automation module loaded successfully." -Level Info
} else {
    Write-Host "Warning: Write-NTKLog not available after loading logging functions." -ForegroundColor Yellow
}

